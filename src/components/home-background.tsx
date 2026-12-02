import { Image } from 'expo-image';
import type { ReactNode } from 'react';
import { StyleSheet, View, useWindowDimensions } from 'react-native';

type HomeBackgroundProps = {
  imageUrl?: string;
  children?: ReactNode;
};

export function HomeBackground({ imageUrl, children }: HomeBackgroundProps) {
  const { width } = useWindowDimensions();

  return (
    <View style={[styles.frame, { width, height: width }]}>
      {imageUrl ? (
        <Image
          source={{ uri: imageUrl }}
          style={StyleSheet.absoluteFill}
          contentFit="cover"
          autoplay
          loading="eager"
        />
      ) : null}
      <View style={[styles.content, { width }]}>{children}</View>
    </View>
  );
}

const styles = StyleSheet.create({
  frame: {
    overflow: 'hidden',
    alignSelf: 'center',
  },
  content: {
    flex: 1,
  },
});
