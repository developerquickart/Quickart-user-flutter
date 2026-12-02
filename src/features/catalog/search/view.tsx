import { FeatureScreen } from '@/core/feature-screen';

import { useSearchViewModel } from './viewmodel';

export default function SearchView() {
  const { title, feature } = useSearchViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
