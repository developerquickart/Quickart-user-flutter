import { FeatureScreen } from '@/core/feature-screen';

import { useWebviewViewModel } from './viewmodel';

export default function WebviewView() {
  const { title, feature } = useWebviewViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
