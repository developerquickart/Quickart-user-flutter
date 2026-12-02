import { FeatureScreen } from '@/core/feature-screen';

import { useFreshFoodViewModel } from './viewmodel';

export default function FreshFoodView() {
  const { title, feature } = useFreshFoodViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
