import { FeatureScreen } from '@/core/feature-screen';

import { useOrderTrackingViewModel } from './viewmodel';

export default function OrderTrackingView() {
  const { title, feature } = useOrderTrackingViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
