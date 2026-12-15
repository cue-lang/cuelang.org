import { StorageService } from './storage-service';

const storage = new StorageService();

const getIdentifier = (bar: HTMLElement): string => 'notification_' + (bar.dataset.notificationBar || 'default');

export const isNotificationBarClosed = (bar: HTMLElement): boolean => storage.getItem(getIdentifier(bar)) === 'hide';

export const setNotificationBarClosed = (bar: HTMLElement): void => {
    storage.setItem(getIdentifier(bar), 'hide');
};

// Tells the stylesheet how much room to make for the bar, see notification-bar.scss
export const updateNotificationBarHeight = (bar: HTMLElement): void => {
    const height = bar.getBoundingClientRect().height;
    document.documentElement.style.setProperty('--notification-bar-height', `${ height }px`);
};
