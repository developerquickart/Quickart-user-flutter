import { useWindowDimensions } from 'react-native';

import { LargeBreakpoint, MaxContentWidth, Spacing, TabletBreakpoint } from '@/constants/theme';

const BASE_WIDTH = 390;

export function useResponsive() {
  const { width, height } = useWindowDimensions();
  const isCompact = width < 360;
  const isTablet = width >= TabletBreakpoint;
  const isLarge = width >= LargeBreakpoint;
  const columns = isLarge ? 3 : isTablet ? 2 : 1;
  const gutter = isLarge ? Spacing.six : isTablet ? Spacing.five : isCompact ? Spacing.three : Spacing.four;
  const contentMaxWidth = Math.min(width, isLarge ? 1100 : MaxContentWidth);
  const widthScale = Math.min(Math.max(width / BASE_WIDTH, 0.9), isTablet ? 1.15 : 1.05);

  function font(size: number) {
    return Math.round(size * widthScale);
  }

  return {
    width,
    height,
    isCompact,
    isTablet,
    isLarge,
    columns,
    gutter,
    contentMaxWidth,
    font,
  };
}
