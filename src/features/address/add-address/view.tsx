import { FeatureScreen } from '@/core/feature-screen';

import { useAddAddressViewModel } from './viewmodel';

export default function AddAddressView() {
  const { title, feature } = useAddAddressViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
