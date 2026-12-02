import { apiRequest } from '@/api/api-request';
import { getPlatform } from '@/session/session';

export type ProfileData = {
  name?: string;
  email?: string;
  user_phone?: string;
  country_code?: string;
  user_image?: string;
  is_verified?: string | number;
};

export type ProfileResponse = {
  status?: string | number;
  message?: string;
  data?: ProfileData | null;
};

export function fetchProfile(userId: string) {
  return apiRequest<ProfileResponse>('/api/show_profile', {
    user_id: userId,
    platform: getPlatform(),
  });
}
