import { FeatureScreen } from '@/core/feature-screen';

import { useCategoriesViewModel } from './viewmodel';

export default function CategoriesView() {
  const { title, feature } = useCategoriesViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
