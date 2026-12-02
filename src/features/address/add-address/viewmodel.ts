import type { AddAddressModel } from './model';

export function useAddAddressViewModel(): AddAddressModel {
  return { title: 'Add Address', feature: 'Address' };
}
