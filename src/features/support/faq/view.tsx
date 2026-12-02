import { FeatureScreen } from '@/core/feature-screen';

import { useFaqViewModel } from './viewmodel';

export default function FaqView() {
  const { title, feature } = useFaqViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
