import type { CancelOrderModel } from './model';

export function useCancelOrderViewModel(): CancelOrderModel {
  return { title: 'Cancel Order', feature: 'Orders' };
}
