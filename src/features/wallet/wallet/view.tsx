import { FeatureScreen } from '@/core/feature-screen';

import { useWalletViewModel } from './viewmodel';

export default function WalletView() {
  const { title, feature } = useWalletViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
