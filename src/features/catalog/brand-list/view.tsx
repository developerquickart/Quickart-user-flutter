import { FeatureScreen } from '@/core/feature-screen';

import { useBrandListViewModel } from './viewmodel';

export default function BrandListView() {
  const { title, feature } = useBrandListViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
