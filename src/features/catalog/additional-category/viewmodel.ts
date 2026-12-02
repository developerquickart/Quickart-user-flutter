import type { AdditionalCategoryModel } from './model';

export function useAdditionalCategoryViewModel(): AdditionalCategoryModel {
  return { title: 'Additional Category', feature: 'Catalog' };
}
