import { Platform, StyleSheet, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

import { ThemedText } from '@/components/themed-text';
import { Spacing } from '@/constants/theme';
import { useResponsive } from '@/hooks/use-responsive';
import { useTheme } from '@/hooks/use-theme';

export function ScreenHeader({ title }: { title: string }) {
  const theme = useTheme();
  const insets = useSafeAreaInsets();
  const { gutter, font, contentMaxWidth, isTablet } = useResponsive();
  const webTopBar = Platform.OS === 'web' && isTablet ? 72 : 0;

  return (
    <View style={[styles.bar, { backgroundColor: theme.header, paddingTop: insets.top + webTopBar }]}>
      <View style={[styles.inner, { maxWidth: contentMaxWidth, paddingHorizontal: gutter }]}>
        <ThemedText
          style={{ color: theme.mainText, fontSize: font(22), lineHeight: font(28), fontWeight: 700 }}>
          {title}
        </ThemedText>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  bar: {
    width: '100%',
  },
  inner: {
    width: '100%',
    alignSelf: 'center',
    paddingVertical: Spacing.three,
  },
});
