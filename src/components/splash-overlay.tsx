import { Image } from 'expo-image';
import * as SplashScreen from 'expo-splash-screen';
import { useEffect, useState } from 'react';
import { StyleSheet, View } from 'react-native';

import { Colors } from '@/constants/theme';

const SPLASH_GIF_URL = 'https://quickart.b-cdn.net/images/app-home-splash-screeneid1.gif';
const SPLASH_MS = 2000;
let splashFinished = false;

export function SplashOverlay() {
  const [visible, setVisible] = useState(!splashFinished);

  useEffect(() => {
    SplashScreen.hideAsync().catch(() => {});
    if (splashFinished) {
      return;
    }
    const timer = setTimeout(() => {
      splashFinished = true;
      setVisible(false);
    }, SPLASH_MS);
    return () => clearTimeout(timer);
  }, []);

  if (!visible) return null;

  return (
    <View style={styles.overlay}>
      <Image
        source={{ uri: SPLASH_GIF_URL }}
        style={StyleSheet.absoluteFill}
        contentFit="cover"
        autoplay
        loading="eager"
      />
    </View>
  );
}

const styles = StyleSheet.create({
  overlay: {
    ...StyleSheet.absoluteFill,
    backgroundColor: Colors.light.background,
    zIndex: 1000,
  },
});
