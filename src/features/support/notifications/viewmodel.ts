import type { NotificationsModel } from './model';

export function useNotificationsViewModel(): NotificationsModel {
  return { title: 'Notifications', feature: 'Support' };
}
