import { FeatureScreen } from '@/core/feature-screen';

import { useCardViewModel } from './viewmodel';

export default function CardView() {
  const { title, feature } = useCardViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
