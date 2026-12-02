import { FeatureScreen } from '@/core/feature-screen';

import { useContactUsViewModel } from './viewmodel';

export default function ContactUsView() {
  const { title, feature } = useContactUsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
