import { FeatureScreen } from '@/core/feature-screen';

import { useSubscriptionCartViewModel } from './viewmodel';

export default function SubscriptionCartView() {
  const { title, feature } = useSubscriptionCartViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
