import type { ContactUsModel } from './model';

export function useContactUsViewModel(): ContactUsModel {
  return { title: 'Contact Us', feature: 'Profile' };
}
