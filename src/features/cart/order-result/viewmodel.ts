import type { OrderResultModel } from './model';

export function useOrderResultViewModel(): OrderResultModel {
  return { title: 'Order Result', feature: 'Cart' };
}
