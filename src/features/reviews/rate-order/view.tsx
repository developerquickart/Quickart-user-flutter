import { FeatureScreen } from '@/core/feature-screen';

import { useRateOrderViewModel } from './viewmodel';

export default function RateOrderView() {
  const { title, feature } = useRateOrderViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
