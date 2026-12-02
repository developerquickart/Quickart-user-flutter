import type { TrialProductsModel } from './model';

export function useTrialProductsViewModel(): TrialProductsModel {
  return { title: 'Trial Products', feature: 'Trial Pack' };
}
