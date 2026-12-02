import { FeatureScreen } from '@/core/feature-screen';

import { useRepeatOrdersViewModel } from './viewmodel';

export default function RepeatOrdersView() {
  const { title, feature } = useRepeatOrdersViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
