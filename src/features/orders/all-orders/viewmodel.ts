import type { AllOrdersModel } from './model';

export function useAllOrdersViewModel(): AllOrdersModel {
  return { title: 'Orders', feature: 'Orders' };
}
