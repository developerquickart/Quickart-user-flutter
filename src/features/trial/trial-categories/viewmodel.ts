import type { TrialCategoriesModel } from './model';

export function useTrialCategoriesViewModel(): TrialCategoriesModel {
  return { title: 'Trial Categories', feature: 'Trial Pack' };
}
