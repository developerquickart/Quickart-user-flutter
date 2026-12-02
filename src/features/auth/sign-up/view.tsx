import { router, useLocalSearchParams } from 'expo-router';
import { useState } from 'react';
import { ScrollView, StyleSheet, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

import { ThemedText } from '@/components/themed-text';
import { Brand } from '@/constants/brand';

import { isApiSuccess, registerDetails } from '../api';
import { AuthButton, AuthField, BackButton, FormError } from '../ui';

function one(value: string | string[] | undefined) {
  return Array.isArray(value) ? (value[0] ?? '') : (value ?? '');
}

export default function SignUpView() {
  const insets = useSafeAreaInsets();
  const params = useLocalSearchParams<{ phone?: string; countryCode?: string; dialCode?: string }>();
  const phone = one(params.phone);
  const countryCode = one(params.countryCode) || '971';
  const dialCode = one(params.dialCode) || 'AE';
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  const submit = async () => {
    if (!name.trim() || !email.includes('@')) {
      setError('Enter your name and a valid email.');
      return;
    }
    setLoading(true);
    setError('');
    try {
      const response = await registerDetails({
        phone,
        countryCode,
        dialCode,
        name: name.trim(),
        email: email.trim(),
        whatsapp: true,
        terms: true,
      });
      if (!isApiSuccess(response)) {
        setError(response.message || 'Could not create the account.');
        return;
      }
      router.push({
        pathname: '/auth/otp',
        params: { phone, countryCode, name: name.trim(), email: email.trim(), screenName: 'signup' },
      });
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'Could not create the account.');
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
      <View style={styles.form}>
        <ThemedText style={styles.heading}>Sign Up</ThemedText>
        <ThemedText style={styles.copy}>This number is new. Add your name and email, then verify the OTP.</ThemedText>
        <AuthField label="Name" required value={name} onChangeText={setName} autoCapitalize="words" />
        <AuthField label="Mobile Number" required value={phone ? `+${countryCode} ${phone}` : ''} editable={false} />
        <AuthField
          label="Email"
          required
          value={email}
          onChangeText={setEmail}
          keyboardType="email-address"
          autoCapitalize="none"
        />
        <FormError message={error} />
        <AuthButton label="Sign Up" loading={loading} onPress={submit} />
        <ThemedText style={styles.loginRow}>
          Already have an account?{' '}
          <ThemedText style={styles.loginLink} onPress={() => router.replace('/auth/login')}>
            Login here
          </ThemedText>
        </ThemedText>
      </View>
    </ScrollView>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: Brand.white,
  },
  form: {
    paddingHorizontal: 25,
    gap: 16,
  },
  heading: {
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
  loginRow: {
    color: Brand.gray,
    fontSize: 14,
    lineHeight: 20,
    textAlign: 'center',
  },
  loginLink: {
    color: Brand.indigo,
    fontSize: 14,
    lineHeight: 20,
    fontWeight: '700',
  },
});
