import { FeatureScreen } from '@/core/feature-screen';

import { useSubscriptionProductsViewModel } from './viewmodel';

export default function SubscriptionProductsView() {
  const { title, feature } = useSubscriptionProductsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
