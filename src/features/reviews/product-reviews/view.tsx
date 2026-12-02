import { FeatureScreen } from '@/core/feature-screen';

import { useProductReviewsViewModel } from './viewmodel';

export default function ProductReviewsView() {
  const { title, feature } = useProductReviewsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
