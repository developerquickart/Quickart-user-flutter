import type { CardModel } from './model';

export function useCardViewModel(): CardModel {
  return { title: 'Card', feature: 'Wallet' };
}
