import type { SearchModel } from './model';

export function useSearchViewModel(): SearchModel {
  return { title: 'Search', feature: 'Catalog' };
}
