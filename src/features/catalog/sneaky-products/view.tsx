import { FeatureScreen } from '@/core/feature-screen';

import { useSneakyProductsViewModel } from './viewmodel';

export default function SneakyProductsView() {
  const { title, feature } = useSneakyProductsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
