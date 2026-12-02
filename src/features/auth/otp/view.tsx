import { router, useLocalSearchParams } from 'expo-router';
import { useRef, useState } from 'react';
import { Pressable, ScrollView, StyleSheet, TextInput, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

import { ThemedText } from '@/components/themed-text';
import { Brand } from '@/constants/brand';
import { updateSession } from '@/session/session';

import { isApiSuccess, resendOtp, userIdFrom, verifyOtp } from '../api';
import { AuthButton, BackButton, FormError } from '../ui';

function one(value: string | string[] | undefined) {
  return Array.isArray(value) ? (value[0] ?? '') : (value ?? '');
}

export default function OtpView() {
  const insets = useSafeAreaInsets();
  const params = useLocalSearchParams<{
    phone?: string;
    countryCode?: string;
    name?: string;
    email?: string;
  }>();
  const phone = one(params.phone);
  const countryCode = one(params.countryCode) || '971';
  const name = one(params.name);
  const email = one(params.email);
  const input = useRef<TextInput>(null);
  const [code, setCode] = useState('');
  const [loading, setLoading] = useState(false);
  const [info, setInfo] = useState('');
  const [error, setError] = useState('');

  const verify = async () => {
    if (code.length < 4) {
      setError('Please enter OTP');
      return;
    }
    setLoading(true);
    setError('');
    try {
      const response = await verifyOtp({ phone, countryCode, otp: code, email, name });
      if (!isApiSuccess(response)) {
        setError(response.message || 'OTP verification failed.');
        return;
      }
      const data = response.data;
      updateSession({
        isLoggedIn: true,
        isGuest: false,
        userId: userIdFrom(data),
        name: data?.name || name,
        email: data?.email || email,
        phone: data?.user_phone || phone,
        countryCode: String(data?.country_code || countryCode),
        image: data?.user_image ?? '',
      });
      router.replace('/');
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'OTP verification failed.');
    } finally {
      setLoading(false);
    }
  };

  const resend = async () => {
    setError('');
    setInfo('');
    try {
      const response = await resendOtp({ phone, countryCode });
      setInfo(response.message || 'OTP sent again.');
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'Could not resend OTP.');
    }
  };

  return (
    <ScrollView
      style={styles.screen}
      contentContainerStyle={{ paddingTop: insets.top + 8, paddingBottom: insets.bottom + 24 }}
      keyboardShouldPersistTaps="handled">
      <BackButton onPress={() => router.back()} />
      <View style={styles.body}>
        <ThemedText style={styles.title}>Verify your details</ThemedText>
        <ThemedText style={styles.copy}>
          Your OTP has been sent to +{countryCode} {phone} through SMS & WhatsApp.
        </ThemedText>
        <Pressable onPress={() => input.current?.focus()} style={styles.boxes}>
          {Array.from({ length: 4 }, (_, index) => (
            <View key={index} style={[styles.box, code.length === index && styles.boxActive]}>
              <ThemedText style={styles.digit}>{code[index] ?? ''}</ThemedText>
            </View>
          ))}
        </Pressable>
        <TextInput
          ref={input}
          value={code}
          onChangeText={(value) => setCode(value.replace(/\D/g, '').slice(0, 4))}
          keyboardType="number-pad"
          textContentType="oneTimeCode"
          autoFocus
          style={styles.hidden}
        />
        <ThemedText style={styles.resendRow}>
          Didn’t receive OTP?{' '}
          <ThemedText style={styles.resend} onPress={resend}>
            Resend
          </ThemedText>
        </ThemedText>
        <FormError message={error} />
        {info ? <ThemedText style={styles.info}>{info}</ThemedText> : null}
        <AuthButton label="Verify & Continue" loading={loading} onPress={verify} />
      </View>
    </ScrollView>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: Brand.white,
  },
  body: {
    paddingHorizontal: 25,
    gap: 16,
  },
  title: {
    color: Brand.black,
    fontSize: 22,
    lineHeight: 28,
    fontWeight: '700',
  },
  copy: {
    color: Brand.gray,
    fontSize: 14,
    lineHeight: 20,
  },
  boxes: {
    flexDirection: 'row',
    gap: 12,
  },
  box: {
    width: 48,
    height: 48,
    borderRadius: 6,
    borderWidth: 1,
    borderColor: Brand.border,
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: Brand.field,
  },
  boxActive: {
    borderColor: Brand.indigo,
    backgroundColor: Brand.purpleSoft,
  },
  digit: {
    color: Brand.black,
    fontSize: 20,
    fontWeight: '700',
  },
  hidden: {
    position: 'absolute',
    opacity: 0,
    height: 1,
    width: 1,
  },
  resendRow: {
    color: Brand.gray,
    fontSize: 14,
    lineHeight: 20,
  },
  resend: {
    color: Brand.indigo,
    fontSize: 14,
    lineHeight: 20,
    fontWeight: '700',
  },
  info: {
    color: Brand.indigo,
    fontSize: 13,
    lineHeight: 18,
  },
});
