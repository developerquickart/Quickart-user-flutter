import { FeatureScreen } from '@/core/feature-screen';

import { useSearchResultsViewModel } from './viewmodel';

export default function SearchResultsView() {
  const { title, feature } = useSearchResultsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
