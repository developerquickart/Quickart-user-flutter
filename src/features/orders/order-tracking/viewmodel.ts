import type { OrderTrackingModel } from './model';

export function useOrderTrackingViewModel(): OrderTrackingModel {
  return { title: 'Order Tracking', feature: 'Orders' };
}
