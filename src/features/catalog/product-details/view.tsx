import { FeatureScreen } from '@/core/feature-screen';

import { useProductDetailsViewModel } from './viewmodel';

export default function ProductDetailsView() {
  const { title, feature } = useProductDetailsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
