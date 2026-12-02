const { withAppDelegate } = require('@expo/config-plugins');

const PACKAGER_LOOKUP =
  'return RCTBundleURLProvider.sharedSettings().jsBundleURL(forBundleRoot: ".expo/.virtual-metro-entry")';

const DIRECT_PACKAGER_URL = `let provider = RCTBundleURLProvider.sharedSettings()
    if let url = provider.jsBundleURL(forBundleRoot: ".expo/.virtual-metro-entry") {
      return url
    }
    let hostFile = Bundle.main.path(forResource: "ip", ofType: "txt")
    let host = hostFile.flatMap { try? String(contentsOfFile: $0, encoding: .utf8) }?
      .trimmingCharacters(in: .whitespacesAndNewlines)
    let packagerHost = (host?.isEmpty == false) ? host! : "localhost"
    return RCTBundleURLProvider.jsBundleURL(
      forBundleRoot: ".expo/.virtual-metro-entry",
      packagerHost: packagerHost,
      enableDev: true,
      enableMinification: false,
      inlineSourceMap: false
    )`;

/** Keep a debug build pointed at Metro when the packager status check fails. */
function withIosDevServer(config) {
  return withAppDelegate(config, (config) => {
    if (config.modResults.language !== 'swift') {
      return config;
    }
    if (config.modResults.contents.includes('packagerHost: packagerHost')) {
      return config;
    }
    if (!config.modResults.contents.includes(PACKAGER_LOOKUP)) {
      return config;
    }
    config.modResults.contents = config.modResults.contents.replace(
      PACKAGER_LOOKUP,
      DIRECT_PACKAGER_URL
    );
    return config;
  });
}

module.exports = withIosDevServer;
