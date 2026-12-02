import { apiRequest } from '@/api/api-request';
import { Copy } from '@/constants/brand';
import { getDeviceId, getPlatform } from '@/session/session';

export type AuthUser = {
  id?: string | number;
  user_id?: string | number;
  name?: string;
  email?: string;
  user_phone?: string;
  country_code?: string;
  user_image?: string;
  is_verified?: string | number;
};

export type AuthResponse = {
  status?: string | number;
  message?: string;
  data?: AuthUser | null;
};

export function isApiSuccess(response: AuthResponse) {
  return String(response.status ?? '') === '1';
}

export function needsRegistration(response: AuthResponse) {
  return (response.message ?? '').toLowerCase().includes(Copy.registerDetails);
}

export function userIdFrom(data?: AuthUser | null) {
  return String(data?.id ?? data?.user_id ?? '');
}

export function loginWithPhone(input: {
  phone: string;
  countryCode: string;
  dialCode: string;
  whatsapp: boolean;
  terms: boolean;
}) {
  return apiRequest<AuthResponse>('/api/login', {
    user_phone: input.phone,
    country_code: input.countryCode,
    is_whatapp_msg_unable: input.whatsapp,
    is_terms_cond_unable: input.terms,
    dial_code: input.dialCode,
    platform: getPlatform(),
  });
}

export function verifyOtp(input: {
  phone: string;
  countryCode: string;
  otp: string;
  email: string;
  name: string;
  referralCode?: string;
}) {
  const deviceId = getDeviceId();
  return apiRequest<AuthResponse>('/api/verify_otp', {
    user_phone: input.phone,
    country_code: input.countryCode,
    otp: input.otp,
    user_email: input.email,
    name: input.name,
    referral_code: input.referralCode ?? '',
    is_terms_cond_unable: true,
    actual_device_id: deviceId,
    is_whatapp_msg_unable: '1',
    uuid: deviceId,
    platform: getPlatform(),
  });
}

export function resendOtp(input: { phone: string; countryCode: string }) {
  return apiRequest<AuthResponse>('/api/resend_otp', {
    user_phone: input.phone,
    country_code: input.countryCode,
    isotptype: 'login',
    platform: getPlatform(),
  });
}

export function registerDetails(input: {
  phone: string;
  countryCode: string;
  dialCode: string;
  name: string;
  email: string;
  whatsapp: boolean;
  terms: boolean;
}) {
  const deviceId = getDeviceId();
  return apiRequest<AuthResponse>('/api/register_details', {
    user_phone: input.phone,
    country_code: input.countryCode,
    user_email: input.email,
    name: input.name,
    referral_code: '',
    is_terms_cond_unable: input.terms,
    is_whatapp_msg_unable: input.whatsapp,
    dial_code: input.dialCode,
    actual_device_id: deviceId,
    device_id: deviceId,
    uuid: deviceId,
    platform: getPlatform(),
  });
}

export function guestLogin() {
  const deviceId = getDeviceId();
  return apiRequest<AuthResponse>('/api/guestlogin', {
    actual_device_id: deviceId,
    device_id: deviceId,
    uuid: deviceId,
    platform: getPlatform(),
  });
}
