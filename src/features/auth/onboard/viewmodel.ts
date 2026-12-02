import type { OnboardModel } from './model';

export function useOnboardViewModel(): OnboardModel {
  return { title: 'Login Onboard', feature: 'Auth' };
}
