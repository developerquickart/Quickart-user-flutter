import type { MapsModel } from './model';

export function useMapsViewModel(): MapsModel {
  return { title: 'Map', feature: 'Address' };
}
