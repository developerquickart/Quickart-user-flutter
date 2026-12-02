import type { AddressListModel } from './model';

export function useAddressListViewModel(): AddressListModel {
  return { title: 'Addresses', feature: 'Address' };
}
