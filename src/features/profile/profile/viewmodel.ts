import type { ProfileModel } from './model';

export function useProfileViewModel(): ProfileModel {
  return { title: 'Profile', feature: 'Profile' };
}
