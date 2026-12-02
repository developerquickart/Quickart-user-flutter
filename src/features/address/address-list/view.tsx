import { FeatureScreen } from '@/core/feature-screen';

import { useAddressListViewModel } from './viewmodel';

export default function AddressListView() {
  const { title, feature } = useAddressListViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
