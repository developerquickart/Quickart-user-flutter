import { Platform } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

const TAB_BAR_HEIGHT = Platform.select({ ios: 49, android: 64, default: 0 }) ?? 0;

export function useTabBarInset() {
  const insets = useSafeAreaInsets();

  if (Platform.OS === 'web') {
    return 0;
  }

  const homeIndicator = Platform.OS === 'ios' ? Math.max(insets.bottom, 34) : insets.bottom;
  return TAB_BAR_HEIGHT + homeIndicator;
}
