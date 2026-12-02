import { FeatureScreen } from '@/core/feature-screen';

import { useCouponsViewModel } from './viewmodel';

export default function CouponsView() {
  const { title, feature } = useCouponsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
