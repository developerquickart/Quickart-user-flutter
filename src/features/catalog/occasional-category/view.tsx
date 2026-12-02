import { FeatureScreen } from '@/core/feature-screen';

import { useOccasionalCategoryViewModel } from './viewmodel';

export default function OccasionalCategoryView() {
  const { title, feature } = useOccasionalCategoryViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
