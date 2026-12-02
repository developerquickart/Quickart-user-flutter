import type { OtpModel } from './model';

export function useOtpViewModel(): OtpModel {
  return { title: 'OTP', feature: 'Auth' };
}
