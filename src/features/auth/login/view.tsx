import { Image } from 'expo-image';
import { router } from 'expo-router';
import { useState } from 'react';
import { Pressable, ScrollView, StyleSheet, TextInput, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

import { ThemedText } from '@/components/themed-text';
import { Brand } from '@/constants/brand';
import { updateSession } from '@/session/session';

import { isApiSuccess, loginWithPhone, needsRegistration, userIdFrom } from '../api';
import { AuthButton, BackButton, FormError } from '../ui';

export default function LoginView() {
  const insets = useSafeAreaInsets();
  const [phone, setPhone] = useState('');
  const [whatsapp, setWhatsapp] = useState(true);
  const [terms, setTerms] = useState(false);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  const sendOtp = async () => {
    const trimmed = phone.replace(/\D/g, '');
    if (trimmed.length < 8) {
      setError('Enter a valid mobile number.');
      return;
    }
    if (!terms) {
      setError('Please accept the terms to continue.');
      return;
    }
    setLoading(true);
    setError('');
    try {
      const response = await loginWithPhone({
        phone: trimmed,
        countryCode: '971',
        dialCode: 'AE',
        whatsapp,
        terms,
      });
      if (needsRegistration(response)) {
        router.push({
          pathname: '/auth/sign-up',
          params: { phone: trimmed, countryCode: '971', dialCode: 'AE' },
        });
        return;
      }
      if (!isApiSuccess(response)) {
        setError(response.message || 'Could not send OTP.');
        return;
      }
      const data = response.data;
      updateSession({
        userId: userIdFrom(data),
        phone: String(data?.user_phone ?? trimmed),
        email: data?.email ?? '',
        name: data?.name ?? '',
        countryCode: String(data?.country_code ?? '971'),
        dialCode: 'AE',
      });
      router.push({
        pathname: '/auth/otp',
        params: {
          phone: String(data?.user_phone ?? trimmed),
          countryCode: String(data?.country_code ?? '971'),
          name: data?.name ?? '',
          email: data?.email ?? '',
          screenName: 'login',
        },
      });
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'Could not send OTP.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <ScrollView
      style={styles.screen}
      contentContainerStyle={{ paddingTop: insets.top + 8, paddingBottom: insets.bottom + 24 }}
      keyboardShouldPersistTaps="handled">
      <BackButton onPress={() => router.back()} />
      <Image source={require('@/assets/images/auth/QuicKart_New_Final.png')} style={styles.logo} contentFit="contain" />
      <View style={styles.form}>
        <ThemedText style={styles.heading}>Login / SignUp</ThemedText>
        <ThemedText style={styles.label}>
          Mobile Number<ThemedText style={styles.required}> *</ThemedText>
        </ThemedText>
        <View style={styles.phoneRow}>
          <View style={styles.code}>
            <ThemedText style={styles.codeText}>+971</ThemedText>
          </View>
          <TextInput
            value={phone}
            onChangeText={setPhone}
            keyboardType="phone-pad"
            placeholder="Mobile number"
            placeholderTextColor="#A3A3A3"
            style={styles.phone}
            maxLength={12}
          />
        </View>
        <CheckRow checked={whatsapp} label="Send me order updates on WhatsApp" onPress={() => setWhatsapp((value) => !value)} />
        <CheckRow checked={terms} label="I agree to the Terms & Conditions" onPress={() => setTerms((value) => !value)} />
        <FormError message={error} />
        <AuthButton label="Continue" loading={loading} onPress={sendOtp} />
      </View>
    </ScrollView>
  );
}

function CheckRow({ checked, label, onPress }: { checked: boolean; label: string; onPress: () => void }) {
  return (
    <Pressable accessibilityRole="checkbox" accessibilityState={{ checked }} onPress={onPress} style={styles.checkRow}>
      <View style={[styles.box, checked && styles.boxOn]}>
        {checked ? <ThemedText style={styles.tick}>✓</ThemedText> : null}
      </View>
      <ThemedText style={styles.checkLabel}>{label}</ThemedText>
    </Pressable>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: Brand.white,
  },
  logo: {
    width: '75%',
    height: 160,
    alignSelf: 'center',
  },
  form: {
    paddingHorizontal: 25,
    paddingTop: 12,
    gap: 14,
  },
  heading: {
    color: Brand.black,
    fontSize: 20,
    lineHeight: 26,
    fontWeight: '700',
  },
  label: {
    color: Brand.text,
    fontSize: 13,
    lineHeight: 18,
    fontWeight: '600',
  },
  required: {
    color: Brand.red,
  },
  phoneRow: {
    flexDirection: 'row',
    alignItems: 'center',
    height: 56,
    borderRadius: 8,
    borderWidth: 1,
    borderColor: Brand.border,
    overflow: 'hidden',
  },
  code: {
    width: 72,
    height: '100%',
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: Brand.field,
    borderRightWidth: 1,
    borderRightColor: Brand.border,
  },
  codeText: {
    color: Brand.black,
    fontSize: 15,
    fontWeight: '600',
  },
  phone: {
    flex: 1,
    height: '100%',
    paddingHorizontal: 12,
    fontSize: 16,
    color: Brand.black,
  },
  checkRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 10,
  },
  box: {
    width: 20,
    height: 20,
    borderRadius: 4,
    borderWidth: 1.5,
    borderColor: Brand.indigo,
    alignItems: 'center',
    justifyContent: 'center',
  },
  boxOn: {
    backgroundColor: Brand.indigo,
  },
  tick: {
    color: Brand.white,
    fontSize: 12,
    lineHeight: 14,
    fontWeight: '700',
  },
  checkLabel: {
    flex: 1,
    color: Brand.text,
    fontSize: 13,
    lineHeight: 18,
  },
});
