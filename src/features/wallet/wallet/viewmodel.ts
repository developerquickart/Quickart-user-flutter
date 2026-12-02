import type { WalletModel } from './model';

export function useWalletViewModel(): WalletModel {
  return { title: 'Wallet', feature: 'Wallet' };
}
