import { FeatureScreen } from '@/core/feature-screen';

import { useTrendingViewModel } from './viewmodel';

export default function TrendingView() {
  const { title, feature } = useTrendingViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
