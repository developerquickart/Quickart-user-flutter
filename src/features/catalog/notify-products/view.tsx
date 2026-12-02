import { FeatureScreen } from '@/core/feature-screen';

import { useNotifyProductsViewModel } from './viewmodel';

export default function NotifyProductsView() {
  const { title, feature } = useNotifyProductsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
