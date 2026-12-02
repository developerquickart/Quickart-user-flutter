import type { SignUpModel } from './model';

export function useSignUpViewModel(): SignUpModel {
  return { title: 'Sign Up', feature: 'Auth' };
}
