import { FeatureScreen } from '@/core/feature-screen';

import { useDailyCartViewModel } from './viewmodel';

export default function DailyCartView() {
  const { title, feature } = useDailyCartViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
