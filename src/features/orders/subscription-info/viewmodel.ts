import type { SubscriptionInfoModel } from './model';

export function useSubscriptionInfoViewModel(): SubscriptionInfoModel {
  return { title: 'Subscription Info', feature: 'Orders' };
}
