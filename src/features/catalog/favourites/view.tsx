import { FeatureScreen } from '@/core/feature-screen';

import { useFavouritesViewModel } from './viewmodel';

export default function FavouritesView() {
  const { title, feature } = useFavouritesViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
