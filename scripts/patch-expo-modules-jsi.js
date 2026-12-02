const fs = require('fs');
const path = require('path');

const file = path.join(
  __dirname,
  '../node_modules/expo-modules-jsi/apple/Sources/ExpoModulesJSI-Cxx/include/RuntimeScheduler.h'
);

if (!fs.existsSync(file)) {
  process.exit(0);
}

const source = fs.readFileSync(file, 'utf8');
if (source.includes('EXPO_RUNTIME_SCHEDULER_CTOR_RETAINED')) {
  process.exit(0);
}

const annotatedConstructor = 'SWIFT_RETURNS_RETAINED RuntimeScheduler(void *scheduler, ScheduleFn fn) noexcept';
if (!source.includes(annotatedConstructor)) {
  process.exit(0);
}

const macro = `// Xcode 26.2 (Swift 6.2) rejects SWIFT_RETURNS_RETAINED on these constructors.
  // Xcode 27+ (clang 18) warns if a shared-reference constructor omits it.
#if defined(__apple_build_version__) && __apple_build_version__ >= 18000000
#define EXPO_RUNTIME_SCHEDULER_CTOR_RETAINED SWIFT_RETURNS_RETAINED
#else
#define EXPO_RUNTIME_SCHEDULER_CTOR_RETAINED
#endif
  EXPO_RUNTIME_SCHEDULER_CTOR_RETAINED RuntimeScheduler(void *scheduler, ScheduleFn fn) noexcept`;

const patched = source
  .replace(annotatedConstructor, macro)
  .replace('SWIFT_RETURNS_RETAINED RuntimeScheduler() {}', 'EXPO_RUNTIME_SCHEDULER_CTOR_RETAINED RuntimeScheduler() {}');

fs.writeFileSync(file, patched);
console.log('Patched expo-modules-jsi RuntimeScheduler.h for Xcode 26.2');

const runtimeFile = path.join(
  __dirname,
  '../node_modules/expo-modules-jsi/apple/Sources/ExpoModulesJSI/Runtime/JavaScriptRuntime.swift'
);

if (!fs.existsSync(runtimeFile)) {
  process.exit(0);
}

let runtime = fs.readFileSync(runtimeFile, 'utf8');
const runtimeOriginal = runtime;

runtime = runtime.replace(
  `      let propertyName = String(cString: propertyName)
      nonisolated(unsafe) let resultPtr = resultPtr

      return withGuaranteedContext(context) { (context: HostObjectContext, runtime) in
        return JavaScriptActor.assumeIsolated {
          return forwardingSwiftErrorsToJS(runtime: runtime) {
            try context.get(propertyName).writeJSIValue(to: resultPtr)
          }
        }
      }`,
  `      let propertyName = String(cString: propertyName)
      let resultBox = NonisolatedUnsafeVar(resultPtr)

      return withGuaranteedContext(context) { (context: HostObjectContext, runtime) in
        return JavaScriptActor.assumeIsolated {
          return forwardingSwiftErrorsToJS(runtime: runtime) {
            try context.get(propertyName).writeJSIValue(to: resultBox.value)
          }
        }
      }`
);

runtime = runtime.replaceAll(
  `    nonisolated(unsafe) let thisPtr = thisPtr
    nonisolated(unsafe) let argumentsPtr = argumentsPtr
    nonisolated(unsafe) let resultPtr = resultPtr`,
  `    let thisBox = NonisolatedUnsafeVar(thisPtr)
    let argumentsBox = NonisolatedUnsafeVar(argumentsPtr)
    let resultBox = NonisolatedUnsafeVar(resultPtr)`
);

runtime = runtime.replaceAll('UnsafeMutablePointer(mutating: thisPtr)', 'UnsafeMutablePointer(mutating: thisBox.value)');
runtime = runtime.replaceAll('start: argumentsPtr, count: argumentsCount', 'start: argumentsBox.value, count: argumentsCount');
runtime = runtime.replaceAll('JavaScriptUnownedValue(runtime.pointee, thisPtr)', 'JavaScriptUnownedValue(runtime.pointee, thisBox.value)');
runtime = runtime.replaceAll('writeJSIValue(to: resultPtr)', 'writeJSIValue(to: resultBox.value)');

if (runtime !== runtimeOriginal) {
  fs.writeFileSync(runtimeFile, runtime);
  console.log('Patched expo-modules-jsi JavaScriptRuntime.swift for Xcode 26.2');
}
