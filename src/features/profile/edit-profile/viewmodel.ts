import type { EditProfileModel } from './model';

export function useEditProfileViewModel(): EditProfileModel {
  return { title: 'Edit Profile', feature: 'Profile' };
}
