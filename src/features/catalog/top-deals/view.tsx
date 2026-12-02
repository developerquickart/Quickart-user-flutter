import { FeatureScreen } from '@/core/feature-screen';

import { useTopDealsViewModel } from './viewmodel';

export default function TopDealsView() {
  const { title, feature } = useTopDealsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
