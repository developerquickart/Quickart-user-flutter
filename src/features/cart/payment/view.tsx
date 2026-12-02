import { FeatureScreen } from '@/core/feature-screen';

import { usePaymentViewModel } from './viewmodel';

export default function PaymentView() {
  const { title, feature } = usePaymentViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
