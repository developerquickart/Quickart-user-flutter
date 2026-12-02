import type { TopDealsModel } from './model';

export function useTopDealsViewModel(): TopDealsModel {
  return { title: 'Top Deals', feature: 'Catalog' };
}
