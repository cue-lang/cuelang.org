// Counting tells clicks on install links apart, as Plausible custom events,
// so that the site's analytics show how many people go on to install CUE, and
// from where.
//
// A link is classified by where it goes, never by markup on the link, so a
// link added later by any page is counted with no edit here; the build's
// counting check (internal/cmd/counting-check) fails on a link that reaches
// an install page in a way this cannot classify. Counting never prevents or
// delays a navigation: the listener only records, and Plausible sends with
// keepalive. It calls window.plausible only when it exists, which is on the
// production site alone, so no other build sends anything.

declare global {
    interface Window {
        plausible?: (event: string, options?: { props: Record<string, string>; }) => void;
    }
}

export type Placement = 'header' | 'footer' | 'announcement' | 'homepage' | 'body';

export interface CountedClick {
    event: string;
    props: Record<string, string>;
}

// The site's own installation page.
const INSTALL_PATH = '/docs/introduction/installation/';

// The public site's host: links to it are links within the site, whichever
// host a build is served from.
const PUBLIC_HOST = 'cuelang.org';

// cue.dev's install page, where the site's "Get CUE" links lead.
const CUE_DEV_HOST = 'cue.dev';
const CUE_DEV_INSTALL_PATH = '/docs/installing-cue/';

// placement is where on the page a link is, from its nearest landmark.
export const placement = (element: Element, pagePath: string): Placement => {
    if (element.closest('.notification-bar')) {
        return 'announcement';
    }
    if (element.closest('#site-header, #mobile-menu')) {
        return 'header';
    }
    if (element.closest('#site-footer')) {
        return 'footer';
    }
    return pagePath === '/' ? 'homepage' : 'body';
};

// linkClick classifies a click on a link with the given href, on the page at
// location, or returns null for a link that is not counted. A link from the
// installation page on to cue.dev's install page is a handover click; any
// other link to an install page is an install click.
export const linkClick = (element: Element, href: string, location: Location): CountedClick | null => {
    let url: URL;
    try {
        url = new URL(href, location.href);
    } catch {
        return null;
    }
    const page = location.pathname;
    const where = placement(element, page);
    if (url.host === CUE_DEV_HOST && url.pathname === CUE_DEV_INSTALL_PATH) {
        if (page === INSTALL_PATH) {
            return { event: 'Handover click', props: { page: page, placement: where } };
        }
        return { event: 'Install click', props: { page: page, placement: where, target: CUE_DEV_HOST } };
    }
    const sameSite = url.origin === location.origin || url.host === PUBLIC_HOST;
    if (sameSite && url.pathname === INSTALL_PATH && page !== INSTALL_PATH) {
        return { event: 'Install click', props: { page: page, placement: where, target: PUBLIC_HOST } };
    }
    return null;
};

const onClick = (event: MouseEvent): void => {
    // A primary click, including one with a modifier key, or a middle click
    // that opens a new tab.
    if (typeof window.plausible !== 'function' || (event.type === 'click' ? event.button !== 0 : event.button !== 1)) {
        return;
    }
    try {
        const target = event.target instanceof Element ? event.target : null;
        const anchor = target?.closest<HTMLAnchorElement>('a[href]');
        const counted = anchor ? linkClick(anchor, anchor.getAttribute('href') ?? '', window.location) : null;
        if (counted) {
            window.plausible(counted.event, { props: counted.props });
        }
    } catch {
        // Counting must never break a page.
    }
};

document.addEventListener('click', onClick, true);
document.addEventListener('auxclick', onClick, true);
