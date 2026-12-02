import { FeatureScreen } from '@/core/feature-screen';

import { useAdditionalCategoryViewModel } from './viewmodel';

export default function AdditionalCategoryView() {
  const { title, feature } = useAdditionalCategoryViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
