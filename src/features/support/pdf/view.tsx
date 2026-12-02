import { FeatureScreen } from '@/core/feature-screen';

import { usePdfViewModel } from './viewmodel';

export default function PdfView() {
  const { title, feature } = usePdfViewModel();
  return <FeatureScreen title={title} feature={feature} />;
}
