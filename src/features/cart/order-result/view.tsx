import { FeatureScreen } from '@/core/feature-screen';

import { useOrderResultViewModel } from './viewmodel';

export default function OrderResultView() {
  const { title, feature } = useOrderResultViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
