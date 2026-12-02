import type { OrderCancelledModel } from './model';

export function useOrderCancelledViewModel(): OrderCancelledModel {
  return { title: 'Order Cancelled', feature: 'Orders' };
}
