import { FeatureScreen } from '@/core/feature-screen';

import { useTermsViewModel } from './viewmodel';

export default function TermsView() {
  const { title, feature } = useTermsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
