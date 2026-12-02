import type { TermsModel } from './model';

export function useTermsViewModel(): TermsModel {
  return { title: 'Terms and Conditions', feature: 'Support' };
}
