import { BaseWidget } from './base-widget';
import { isNotificationBarClosed, setNotificationBarClosed, updateNotificationBarHeight } from '../helpers/notification-bar';

export class NotificationBar extends BaseWidget {
    public static readonly NAME = 'notification-bar';

    private readonly closeButton: HTMLButtonElement;

    constructor(element: HTMLElement) {
        super(element);

        this.closeButton = element.querySelector<HTMLButtonElement>('.notification-bar__close');
    }

    public static registerWidget(): void {
        if (window.app !== undefined) {
            window.app.addWidget({
                name: NotificationBar.NAME,
                load: NotificationBar.attachWidgetToElements,
            });
        }
    }

    public static attachWidgetToElements(container: HTMLElement | Document): void {
        const elements = container.querySelectorAll<HTMLElement>(`[data-${ NotificationBar.NAME }]`);
        elements.forEach((element) => {
            const newWidget = new NotificationBar(element);
            newWidget.init();
        });
    }

    public init(): void {
        if (!isNotificationBarClosed(this.element)) {
            this.closeButton.addEventListener('click', () => { this.onClose(); });
            this.show();

            // The height changes when the text wraps differently, and when the bar is closed
            new ResizeObserver(() => { updateNotificationBarHeight(this.element); }).observe(this.element);
        }
    }

    public onClose(): void {
        this.hide();
        setNotificationBarClosed(this.element);
    }

    public show(): void {
        this.element.classList.remove('is-hidden');
    }

    public hide(): void {
        this.element.classList.add('is-hidden');
    }
}

if (document.readyState !== 'loading') {
    // Ready to go!
    NotificationBar.registerWidget();
    NotificationBar.attachWidgetToElements(document);
}
else {
    // Still loading, so wait...
    document.addEventListener('DOMContentLoaded', () => {
        NotificationBar.registerWidget();
        NotificationBar.attachWidgetToElements(document);
    });
}
