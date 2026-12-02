import { FeatureScreen } from '@/core/feature-screen';

import { useOrderCancelledViewModel } from './viewmodel';

export default function OrderCancelledView() {
  const { title, feature } = useOrderCancelledViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
