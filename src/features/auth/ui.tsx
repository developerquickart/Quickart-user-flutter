import { SymbolView } from 'expo-symbols';
import { ActivityIndicator, Pressable, StyleSheet, TextInput, View, type TextInputProps } from 'react-native';

import { ThemedText } from '@/components/themed-text';
import { Brand } from '@/constants/brand';

export function AuthButton({
  label,
  onPress,
  disabled,
  loading,
  variant = 'primary',
}: {
  label: string;
  onPress: () => void;
  disabled?: boolean;
  loading?: boolean;
  variant?: 'primary' | 'ghost';
}) {
  const ghost = variant === 'ghost';
  return (
    <Pressable
      accessibilityRole="button"
      disabled={disabled || loading}
      onPress={onPress}
      style={[styles.button, ghost ? styles.ghost : styles.primary, (disabled || loading) && styles.disabled]}>
      {loading ? (
        <ActivityIndicator color={ghost ? Brand.indigo : Brand.white} />
      ) : (
        <ThemedText style={[styles.buttonLabel, ghost ? styles.ghostLabel : styles.primaryLabel]}>{label}</ThemedText>
      )}
    </Pressable>
  );
}

export function AuthField({
  label,
  required,
  ...input
}: TextInputProps & { label: string; required?: boolean }) {
  return (
    <View style={styles.field}>
      <ThemedText style={styles.fieldLabel}>
        {label}
        {required ? <ThemedText style={styles.required}> *</ThemedText> : null}
      </ThemedText>
      <TextInput placeholderTextColor="#A3A3A3" style={styles.input} {...input} />
    </View>
  );
}

export function BackButton({ onPress }: { onPress: () => void }) {
  return (
    <Pressable accessibilityRole="button" accessibilityLabel="Back" onPress={onPress} style={styles.back}>
      <SymbolView name={{ ios: 'chevron.left', android: 'arrow_back', web: 'arrow_back' }} tintColor={Brand.black} size={28} />
    </Pressable>
  );
}

export function FormError({ message }: { message: string }) {
  if (!message) {
    return null;
  }
  return <ThemedText style={styles.error}>{message}</ThemedText>;
}

const styles = StyleSheet.create({
  button: {
    height: 48,
    borderRadius: 10,
    alignItems: 'center',
    justifyContent: 'center',
    paddingHorizontal: 24,
  },
  primary: {
    backgroundColor: Brand.indigo,
  },
  ghost: {
    backgroundColor: Brand.white,
    borderWidth: 1,
    borderColor: Brand.indigo,
  },
  disabled: {
    opacity: 0.55,
  },
  buttonLabel: {
    fontSize: 16,
    lineHeight: 20,
    fontWeight: '700',
  },
  primaryLabel: {
    color: Brand.white,
  },
  ghostLabel: {
    color: Brand.indigo,
  },
  field: {
    gap: 8,
  },
  fieldLabel: {
    color: Brand.text,
    fontSize: 13,
    lineHeight: 18,
    fontWeight: '600',
  },
  required: {
    color: Brand.red,
    fontSize: 14,
    lineHeight: 18,
  },
  input: {
    height: 52,
    borderRadius: 8,
    borderWidth: 1,
    borderColor: Brand.border,
    backgroundColor: Brand.white,
    paddingHorizontal: 14,
    fontSize: 16,
    color: Brand.black,
  },
  back: {
    width: 46,
    height: 46,
    alignItems: 'center',
    justifyContent: 'center',
  },
  error: {
    color: Brand.red,
    fontSize: 13,
    lineHeight: 18,
    fontWeight: '500',
  },
});
