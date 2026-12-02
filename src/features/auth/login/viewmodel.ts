import type { LoginModel } from './model';

export function useLoginViewModel(): LoginModel {
  return { title: 'Login', feature: 'Auth' };
}
