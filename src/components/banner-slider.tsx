import { Image } from 'expo-image';
import { useEffect, useRef } from 'react';
import { Animated, StyleSheet, View, useWindowDimensions } from 'react-native';

export type BannerSlide = {
  id: string;
  imageUrl: string;
};

type BannerSliderProps = {
  data: BannerSlide[];
  overlap?: number;
};

const SLIDE_MS = 3000;
const RIGHT_MARGIN = 10;

export function BannerSlider({ data, overlap = 0 }: BannerSliderProps) {
  const { width } = useWindowDimensions();
  const cardWidth = width - RIGHT_MARGIN;
  const cardHeight = cardWidth / 2;
  const stride = cardWidth + RIGHT_MARGIN;
  const offset = useRef(new Animated.Value(0)).current;

  useEffect(() => {
    if (data.length < 2) {
      offset.setValue(0);
      return;
    }

    let index = 0;
    let stopped = false;
    let wait: ReturnType<typeof setTimeout> | undefined;

    const move = () => {
      if (stopped) {
        return;
      }
      index = (index + 1) % data.length;
      Animated.timing(offset, {
        toValue: -index * stride,
        duration: SLIDE_MS,
        useNativeDriver: true,
      }).start(({ finished }) => {
        if (finished && !stopped) {
          wait = setTimeout(move, SLIDE_MS);
        }
      });
    };

    wait = setTimeout(move, SLIDE_MS);

    return () => {
      stopped = true;
      if (wait) {
        clearTimeout(wait);
      }
      offset.stopAnimation();
    };
  }, [data.length, offset, stride]);

  if (data.length === 0) {
    return null;
  }

  return (
    <View style={[styles.wrap, { width, height: cardHeight, marginTop: -overlap }]}>
      <Animated.View style={[styles.row, { transform: [{ translateX: offset }] }]}>
        {data.map((item) => (
          <Image
            key={item.id}
            source={{ uri: item.imageUrl }}
            style={{ width: cardWidth, height: cardHeight, marginRight: RIGHT_MARGIN }}
            contentFit="cover"
            autoplay
          />
        ))}
      </Animated.View>
    </View>
  );
}

const styles = StyleSheet.create({
  wrap: {
    overflow: 'hidden',
    zIndex: 2,
  },
  row: {
    flexDirection: 'row',
  },
});
