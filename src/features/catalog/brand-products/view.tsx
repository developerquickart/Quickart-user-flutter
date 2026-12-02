import { FeatureScreen } from '@/core/feature-screen';

import { useBrandProductsViewModel } from './viewmodel';

export default function BrandProductsView() {
  const { title, feature } = useBrandProductsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
