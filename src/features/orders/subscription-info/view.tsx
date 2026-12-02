import { FeatureScreen } from '@/core/feature-screen';

import { useSubscriptionInfoViewModel } from './viewmodel';

export default function SubscriptionInfoView() {
  const { title, feature } = useSubscriptionInfoViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
