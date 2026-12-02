import type { WebviewModel } from './model';

export function useWebviewViewModel(): WebviewModel {
  return { title: 'Web', feature: 'Support' };
}
