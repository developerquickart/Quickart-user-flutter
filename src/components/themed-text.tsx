import { Platform, StyleSheet, Text, type TextProps } from 'react-native';

import { Fonts, ThemeColor } from '@/constants/theme';
import { useResponsive } from '@/hooks/use-responsive';
import { useTheme } from '@/hooks/use-theme';

export type ThemedTextProps = TextProps & {
  type?: 'default' | 'title' | 'small' | 'smallBold' | 'subtitle' | 'link' | 'linkPrimary' | 'code';
  themeColor?: ThemeColor;
};

export function ThemedText({ style, type = 'default', themeColor, ...rest }: ThemedTextProps) {
  const theme = useTheme();
  const { font } = useResponsive();
  const colorKey = themeColor ?? (type === 'link' || type === 'linkPrimary' ? 'button' : 'text');

  return (
    <Text
      style={[
        { color: theme[colorKey] },
        type === 'default' && [styles.default, { fontSize: font(16), lineHeight: font(24) }],
        type === 'title' && [styles.title, { fontSize: font(40), lineHeight: font(46) }],
        type === 'small' && [styles.small, { fontSize: font(14), lineHeight: font(20) }],
        type === 'smallBold' && [styles.smallBold, { fontSize: font(14), lineHeight: font(20) }],
        type === 'subtitle' && [styles.subtitle, { fontSize: font(28), lineHeight: font(36) }],
        type === 'link' && [styles.link, { fontSize: font(14), lineHeight: font(20) }],
        type === 'linkPrimary' && [styles.linkPrimary, { fontSize: font(14), lineHeight: font(20) }],
        type === 'code' && [styles.code, { fontSize: font(12), lineHeight: font(16) }],
        style,
      ]}
      {...rest}
    />
  );
}

const styles = StyleSheet.create({
  small: {
    fontSize: 14,
    lineHeight: 20,
    fontWeight: 500,
  },
  smallBold: {
    fontSize: 14,
    lineHeight: 20,
    fontWeight: 700,
  },
  default: {
    fontSize: 16,
    lineHeight: 24,
    fontWeight: 500,
  },
  title: {
    fontWeight: 600,
  },
  subtitle: {
    fontWeight: 600,
  },
  link: {
    fontWeight: 600,
  },
  linkPrimary: {
    fontWeight: 600,
  },
  code: {
    fontFamily: Fonts.mono,
    fontWeight: Platform.select({ android: 700 }) ?? 500,
    fontSize: 12,
  },
});
