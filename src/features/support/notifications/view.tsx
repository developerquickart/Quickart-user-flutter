import { FeatureScreen } from '@/core/feature-screen';

import { useNotificationsViewModel } from './viewmodel';

export default function NotificationsView() {
  const { title, feature } = useNotificationsViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
