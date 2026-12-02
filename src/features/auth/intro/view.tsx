import { Image } from 'expo-image';
import { router } from 'expo-router';
import { useRef, useState } from 'react';
import { Pressable, ScrollView, StyleSheet, View, useWindowDimensions } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

import { ThemedText } from '@/components/themed-text';
import { Brand } from '@/constants/brand';

import { AuthButton } from '../ui';

const SLIDES = [
  require('@/assets/images/auth/Flash_screen_1.png'),
  require('@/assets/images/auth/Flash_screen_2.png'),
  require('@/assets/images/auth/Flash_screen_3.png'),
  require('@/assets/images/auth/Flash_screen_4.png'),
];

export default function IntroView() {
  const insets = useSafeAreaInsets();
  const { width } = useWindowDimensions();
  const scroller = useRef<ScrollView>(null);
  const [index, setIndex] = useState(0);
  const last = index === SLIDES.length - 1;

  const goOnboard = () => router.replace('/auth/onboard');

  const next = () => {
    if (last) {
      goOnboard();
      return;
    }
    const nextIndex = index + 1;
    scroller.current?.scrollTo({ x: width * nextIndex, animated: true });
    setIndex(nextIndex);
  };

  return (
    <View style={[styles.screen, { paddingTop: insets.top, paddingBottom: insets.bottom + 16 }]}>
      <View style={styles.top}>
        <Pressable onPress={goOnboard} hitSlop={8}>
          <ThemedText style={styles.skip}>{last ? '' : 'Skip'}</ThemedText>
        </Pressable>
      </View>
      <ScrollView
        ref={scroller}
        horizontal
        pagingEnabled
        showsHorizontalScrollIndicator={false}
        onMomentumScrollEnd={(event) => {
          setIndex(Math.round(event.nativeEvent.contentOffset.x / width));
        }}>
        {SLIDES.map((slide) => (
          <Image key={String(slide)} source={slide} style={{ width, height: width * 1.15 }} contentFit="contain" />
        ))}
      </ScrollView>
      <View style={styles.dots}>
        {SLIDES.map((slide, dot) => (
          <View key={String(slide)} style={[styles.dot, dot === index && styles.dotActive]} />
        ))}
      </View>
      <View style={styles.action}>
        <AuthButton label={last ? 'Next  >>>' : 'Next'} onPress={next} />
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: Brand.white,
  },
  top: {
    alignItems: 'flex-end',
    paddingHorizontal: 20,
    minHeight: 32,
  },
  skip: {
    color: Brand.indigo,
    fontSize: 16,
    lineHeight: 22,
    fontWeight: '600',
  },
  dots: {
    flexDirection: 'row',
    justifyContent: 'center',
    gap: 8,
    marginVertical: 12,
  },
  dot: {
    width: 8,
    height: 8,
    borderRadius: 4,
    backgroundColor: Brand.border,
  },
  dotActive: {
    width: 18,
    backgroundColor: Brand.indigo,
  },
  action: {
    paddingHorizontal: 24,
  },
});
