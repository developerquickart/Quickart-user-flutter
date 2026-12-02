import type { SearchResultsModel } from './model';

export function useSearchResultsViewModel(): SearchResultsModel {
  return { title: 'Search Results', feature: 'Catalog' };
}
