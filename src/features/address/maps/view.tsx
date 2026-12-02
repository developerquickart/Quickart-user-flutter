import { FeatureScreen } from '@/core/feature-screen';

import { useMapsViewModel } from './viewmodel';

export default function MapsView() {
  const { title, feature } = useMapsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
