import type { PaymentModel } from './model';

export function usePaymentViewModel(): PaymentModel {
  return { title: 'Payment', feature: 'Cart' };
}
