import { FeatureScreen } from '@/core/feature-screen';

import { useTrialCartViewModel } from './viewmodel';

export default function TrialCartView() {
  const { title, feature } = useTrialCartViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
