import type { CategoriesModel } from './model';

export function useCategoriesViewModel(): CategoriesModel {
  return { title: 'Categories', feature: 'Catalog' };
}
