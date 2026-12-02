import { FeatureScreen } from '@/core/feature-screen';

import { useTrialCategoriesViewModel } from './viewmodel';

export default function TrialCategoriesView() {
  const { title, feature } = useTrialCategoriesViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
