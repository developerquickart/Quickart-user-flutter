import { Image } from 'expo-image';
import { router } from 'expo-router';
import { useState } from 'react';
import { StyleSheet, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

import { ThemedText } from '@/components/themed-text';
import { Brand } from '@/constants/brand';
import { updateSession } from '@/session/session';

import { guestLogin, isApiSuccess, userIdFrom } from '../api';
import { AuthButton, FormError } from '../ui';

export default function OnboardView() {
  const insets = useSafeAreaInsets();
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  const continueAsGuest = async () => {
    setLoading(true);
    setError('');
    try {
      const response = await guestLogin();
      if (!isApiSuccess(response)) {
        setError(response.message || 'Guest login failed.');
        return;
      }
      const data = response.data;
      updateSession({
        isLoggedIn: true,
        isGuest: true,
        userId: userIdFrom(data),
        name: data?.name || 'Guest',
        phone: data?.user_phone ?? '',
        email: data?.email ?? '',
        countryCode: '971',
        dialCode: 'AE',
        image: data?.user_image ?? '',
      });
      router.replace('/');
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'Guest login failed.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <View style={styles.screen}>
      <Image source={require('@/assets/images/auth/sign_in_page.png')} style={StyleSheet.absoluteFill} contentFit="cover" />
      <View style={[styles.content, { paddingTop: insets.top + 90, paddingBottom: insets.bottom + 28 }]}>
        <ThemedText style={styles.title}>Enjoy Freshness{'\n'}Delivered Daily</ThemedText>
        <ThemedText style={styles.subtitle}>
          Get all your fresh picks at QuicKart! Experience nature&apos;s freshest offerings, everyday.
        </ThemedText>
        <View style={styles.actions}>
          <AuthButton label="Sign Up / Login" onPress={() => router.push('/auth/login')} />
          <AuthButton label="Guest Login" variant="ghost" loading={loading} onPress={continueAsGuest} />
          <FormError message={error} />
        </View>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: Brand.page,
  },
  content: {
    flex: 1,
    paddingHorizontal: 28,
    justifyContent: 'space-between',
  },
  title: {
    color: Brand.black,
    fontSize: 28,
    lineHeight: 36,
    fontWeight: '600',
    textAlign: 'center',
    letterSpacing: 1,
  },
  subtitle: {
    color: Brand.gray,
    fontSize: 15,
    lineHeight: 22,
    fontWeight: '500',
    textAlign: 'center',
    marginTop: 16,
  },
  actions: {
    gap: 12,
    width: '100%',
    maxWidth: 320,
    alignSelf: 'center',
  },
});
