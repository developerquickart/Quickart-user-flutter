import { FeatureScreen } from '@/core/feature-screen';

import { useTrialProductsViewModel } from './viewmodel';

export default function TrialProductsView() {
  const { title, feature } = useTrialProductsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
