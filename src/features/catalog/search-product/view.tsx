import { FeatureScreen } from '@/core/feature-screen';

import { useSearchProductViewModel } from './viewmodel';

export default function SearchProductView() {
  const { title, feature } = useSearchProductViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
