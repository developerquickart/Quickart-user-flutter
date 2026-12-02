import { FeatureScreen } from '@/core/feature-screen';

import { useSearchByBannerViewModel } from './viewmodel';

export default function SearchByBannerView() {
  const { title, feature } = useSearchByBannerViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
