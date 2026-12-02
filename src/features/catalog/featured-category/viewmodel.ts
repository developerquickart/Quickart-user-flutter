import type { FeaturedCategoryModel } from './model';

export function useFeaturedCategoryViewModel(): FeaturedCategoryModel {
  return { title: 'Featured Category', feature: 'Catalog' };
}
