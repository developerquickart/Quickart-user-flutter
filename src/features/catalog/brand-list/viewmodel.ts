import type { BrandListModel } from './model';

export function useBrandListViewModel(): BrandListModel {
  return { title: 'Brands', feature: 'Catalog' };
}
