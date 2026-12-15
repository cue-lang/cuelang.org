import { isNotificationBarClosed, updateNotificationBarHeight } from './helpers/notification-bar';

// Runs inline, directly after the markup of the bar and before the rest of the
// page. The bar is then there from the first paint, instead of pushing the page
// down once the main script has loaded.
const bar = document.querySelector<HTMLElement>('[data-notification-bar]');

if (bar && !isNotificationBarClosed(bar)) {
    bar.classList.remove('is-hidden');
    updateNotificationBarHeight(bar);
}
