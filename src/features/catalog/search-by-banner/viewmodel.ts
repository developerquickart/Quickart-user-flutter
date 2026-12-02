import type { SearchByBannerModel } from './model';

export function useSearchByBannerViewModel(): SearchByBannerModel {
  return { title: 'Banner Search', feature: 'Catalog' };
}
