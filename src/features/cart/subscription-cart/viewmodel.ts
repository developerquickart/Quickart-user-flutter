import type { SubscriptionCartModel } from './model';

export function useSubscriptionCartViewModel(): SubscriptionCartModel {
  return { title: 'Subscription Cart', feature: 'Cart' };
}
