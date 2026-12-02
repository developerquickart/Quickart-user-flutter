import { FeatureScreen } from '@/core/feature-screen';

import { useSearchByPopupViewModel } from './viewmodel';

export default function SearchByPopupView() {
  const { title, feature } = useSearchByPopupViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
