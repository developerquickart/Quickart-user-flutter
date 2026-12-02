import { FeatureScreen } from '@/core/feature-screen';

import { useEditProfileViewModel } from './viewmodel';

export default function EditProfileView() {
  const { title, feature } = useEditProfileViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
