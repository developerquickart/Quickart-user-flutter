import type { ProductDetailsModel } from './model';

export function useProductDetailsViewModel(): ProductDetailsModel {
  return { title: 'Product Details', feature: 'Catalog' };
}
