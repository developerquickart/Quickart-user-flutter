import { FeatureScreen } from '@/core/feature-screen';

import { useSubCategoriesViewModel } from './viewmodel';

export default function SubCategoriesView() {
  const { title, feature } = useSubCategoriesViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
