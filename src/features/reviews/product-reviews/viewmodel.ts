import type { ProductReviewsModel } from './model';

export function useProductReviewsViewModel(): ProductReviewsModel {
  return { title: 'Product Reviews', feature: 'Reviews' };
}
