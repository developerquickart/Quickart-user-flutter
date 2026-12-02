import type { SubscriptionProductsModel } from './model';

export function useSubscriptionProductsViewModel(): SubscriptionProductsModel {
  return { title: 'Subscription', feature: 'Orders' };
}
