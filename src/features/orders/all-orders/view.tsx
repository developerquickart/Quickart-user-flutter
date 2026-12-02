import { FeatureScreen } from '@/core/feature-screen';

import { useAllOrdersViewModel } from './viewmodel';

export default function AllOrdersView() {
  const { title, feature } = useAllOrdersViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
