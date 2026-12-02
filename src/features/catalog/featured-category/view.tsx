import { FeatureScreen } from '@/core/feature-screen';

import { useFeaturedCategoryViewModel } from './viewmodel';

export default function FeaturedCategoryView() {
  const { title, feature } = useFeaturedCategoryViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
