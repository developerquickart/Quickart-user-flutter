import type { TrialCartModel } from './model';

export function useTrialCartViewModel(): TrialCartModel {
  return { title: 'Trial Cart', feature: 'Trial Pack' };
}
