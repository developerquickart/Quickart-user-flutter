import type { SearchProductModel } from './model';

export function useSearchProductViewModel(): SearchProductModel {
  return { title: 'Search Product', feature: 'Catalog' };
}
