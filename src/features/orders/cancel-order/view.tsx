import { FeatureScreen } from '@/core/feature-screen';

import { useCancelOrderViewModel } from './viewmodel';

export default function CancelOrderView() {
  const { title, feature } = useCancelOrderViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
