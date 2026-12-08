// Copyright 2026 The CUE Authors
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

package main

import (
	"bufio"
	"fmt"
	"io/fs"
	"net/url"
	"os"
	"path"
	"path/filepath"
	"regexp"
	"slices"
	"sort"
	"strings"

	"golang.org/x/net/html"
	"golang.org/x/net/html/atom"
)

// declaration is one entry of uncounted (uncounted.go): pages left
// uncounted on purpose.
type declaration struct {
	pattern string
	reason  string
}

// matches reports whether the site-relative file path p matches pattern,
// a path.Match pattern in which a final "/**" matches everything below.
func (d declaration) matches(p string) bool {
	if prefix, ok := strings.CutSuffix(d.pattern, "/**"); ok {
		return strings.HasPrefix(p, prefix+"/")
	}
	ok, _ := path.Match(d.pattern, p)
	return ok
}

// page is what the check reads from one HTML file.
type page struct {
	file string   // site-relative file path, such as docs/index.html
	url  *url.URL // where the page is published, relative to the site
	doc  *html.Node

	stub          bool   // a Hugo alias stub
	refreshTarget string // a stub's destination
}

// check runs every rule over the built site in dir.
func check(dir string, c *config) ([]failure, error) {
	decls := uncounted
	pages, err := readPages(dir)
	if err != nil {
		return nil, err
	}
	redirects, err := readRedirects(filepath.Join(dir, "_redirects"))
	if err != nil {
		return nil, err
	}

	// detours are the site paths that lead to the install page without
	// being it: alias stubs and Netlify redirects. A link through one of
	// them cannot be told apart as an install click.
	detours := map[string]bool{}
	if c.install != "" {
		for _, p := range pages {
			if !p.stub {
				continue
			}
			if u := c.sameSite(p.url.ResolveReference(mustParse(p.refreshTarget))); u != nil && u.Path == c.install {
				detours[p.url.Path] = true
			}
		}
		for from, to := range redirects {
			if u := c.sameSite(mustParse(to)); u != nil && u.Path == c.install {
				detours[from] = true
			}
		}
	}

	var failures []failure
	add := func(rule, file, detail string) {
		failures = append(failures, failure{rule, "/" + file, detail})
	}
	used := make([]bool, len(decls))
	for _, p := range pages {
		declared := false
		for i, d := range decls {
			if d.matches(p.file) {
				used[i] = true
				declared = true
			}
		}
		a := analyticsOf(p.doc, c.domain)
		switch {
		case c.public && !p.stub && !declared && !a.counted():
			add("uncounted-page", p.file, a.missing())
		case !c.public && a.any:
			add("counting-outside-production", p.file, "it loads or calls the analytics, which only the public site may")
		}
		if c.public {
			for _, reason := range a.consent {
				add("consent-blocks-counting", p.file, reason)
			}
		}
		for _, l := range links(p.doc) {
			u, err := p.url.Parse(l.href)
			if err != nil {
				continue
			}
			kind, detail := c.classify(u, p.url.Path, detours)
			switch kind {
			case kindUnclassifiable:
				add("unclassifiable-link", p.file, fmt.Sprintf("%s: %s", l.href, detail))
			case kindInstall:
				if want := l.expectedPlacement(); want != "" {
					if got := placement(l.node, p.url.Path); got != want {
						add("missing-landmark", p.file, fmt.Sprintf(
							"%s: the counting would place this %s link in %q; it must be inside the %s landmark",
							l.href, want, got, landmarkOf[want]))
					}
				}
			}
		}
	}
	for i, d := range decls {
		if !used[i] {
			failures = append(failures, failure{"stale-declaration", d.pattern, "no page matches it; remove it from uncounted.go"})
		}
	}
	sort.SliceStable(failures, func(i, j int) bool {
		if failures[i].path != failures[j].path {
			return failures[i].path < failures[j].path
		}
		return failures[i].rule < failures[j].rule
	})
	return failures, nil
}

func mustParse(s string) *url.URL {
	u, err := url.Parse(s)
	if err != nil {
		return &url.URL{}
	}
	return u
}

// readPages parses every HTML file under dir.
func readPages(dir string) ([]*page, error) {
	var pages []*page
	err := filepath.WalkDir(dir, func(p string, d fs.DirEntry, err error) error {
		if err != nil || d.IsDir() || !strings.HasSuffix(p, ".html") {
			return err
		}
		rel, err := filepath.Rel(dir, p)
		if err != nil {
			return err
		}
		rel = filepath.ToSlash(rel)
		f, err := os.Open(p)
		if err != nil {
			return err
		}
		defer f.Close()
		doc, err := html.Parse(f)
		if err != nil {
			return fmt.Errorf("%s: %v", rel, err)
		}
		pg := &page{file: rel, url: publishedURL(rel), doc: doc}
		pg.stub, pg.refreshTarget = aliasStub(doc)
		pages = append(pages, pg)
		return nil
	})
	return pages, err
}

// publishedURL is the site path a file is served at: a directory's
// index.html is the directory.
func publishedURL(rel string) *url.URL {
	p := "/" + rel
	if dir, ok := strings.CutSuffix(p, "/index.html"); ok {
		p = dir + "/"
	}
	return &url.URL{Path: p}
}

// readRedirects reads Netlify's _redirects: each line is a source path,
// a destination and an optional status.
func readRedirects(file string) (map[string]string, error) {
	r := map[string]string{}
	f, err := os.Open(file)
	if os.IsNotExist(err) {
		return r, nil
	}
	if err != nil {
		return nil, err
	}
	defer f.Close()
	s := bufio.NewScanner(f)
	for s.Scan() {
		fields := strings.Fields(s.Text())
		if len(fields) < 2 || strings.HasPrefix(fields[0], "#") || strings.ContainsAny(fields[0], "*:") {
			continue
		}
		r[fields[0]] = fields[1]
	}
	return r, s.Err()
}

// aliasStub reports whether doc is a redirect, which is not counted: a
// Hugo alias stub (a meta refresh, no script, and nothing in the body), or
// a page of the redirect layout (hugo/layouts/redirect), whose meta
// refresh leads where its canonical link names. It returns the
// destination.
func aliasStub(doc *html.Node) (bool, string) {
	target, canonical := "", ""
	script, content := false, false
	for n := range doc.Descendants() {
		switch {
		case n.Type == html.ElementNode && n.DataAtom == atom.Meta && strings.EqualFold(attr(n, "http-equiv"), "refresh"):
			_, after, ok := strings.Cut(attr(n, "content"), "url=")
			if ok {
				target = strings.TrimSpace(after)
			}
		case n.Type == html.ElementNode && n.DataAtom == atom.Link && attr(n, "rel") == "canonical":
			canonical = attr(n, "href")
		case n.Type == html.ElementNode && n.DataAtom == atom.Script:
			script = true
		case inBody(n) && (n.Type == html.ElementNode || n.Type == html.TextNode && strings.TrimSpace(n.Data) != ""):
			content = true
		}
	}
	if target == "" {
		return false, ""
	}
	return (!script && !content) || canonical == target, target
}

func inBody(n *html.Node) bool {
	for p := n.Parent; p != nil; p = p.Parent {
		if p.DataAtom == atom.Body {
			return true
		}
	}
	return false
}

func attr(n *html.Node, key string) string {
	for _, a := range n.Attr {
		if a.Key == key {
			return a.Val
		}
	}
	return ""
}

func hasClass(n *html.Node, class string) bool {
	return slices.Contains(strings.Fields(attr(n, "class")), class)
}

// analytics is what a page does with the analytics.
type analytics struct {
	script  bool     // loads Plausible's script for the site's domain
	stub    bool     // defines the queue that events wait in
	any     bool     // loads or calls Plausible in any way
	consent []string // ways the counting would wait on consent
}

func (a analytics) counted() bool { return a.script && a.stub }

func (a analytics) missing() string {
	switch {
	case !a.script:
		return "it does not load the analytics script for the site's domain"
	default:
		return "it does not define window.plausible's queue, so no event can be counted"
	}
}

// consentAttr matches the attributes with which consent managers hold a
// script back until consent is given.
var consentAttr = regexp.MustCompile(`^data-(cookieyes|cookiecategory|cookieconsent|category)`)

func analyticsOf(doc *html.Node, domain string) analytics {
	var a analytics
	for n := range doc.Descendants() {
		if n.Type != html.ElementNode || n.DataAtom != atom.Script {
			continue
		}
		src := attr(n, "src")
		text := ""
		if n.FirstChild != nil {
			text = n.FirstChild.Data
		}
		isScript := strings.Contains(src, "plausible.io/js/")
		isStub := strings.Contains(text, "window.plausible") && strings.Contains(text, ".q")
		if isScript || strings.Contains(src, "plausible.io") || strings.Contains(text, "plausible(") || strings.Contains(text, "window.plausible") {
			a.any = true
		}
		if isScript && attr(n, "data-domain") == domain {
			a.script = true
		}
		if isStub {
			a.stub = true
		}
		if !isScript && !isStub {
			continue
		}
		which := "the analytics script"
		if isStub {
			which = "the analytics queue"
		}
		switch t := strings.ToLower(attr(n, "type")); t {
		case "", "text/javascript", "application/javascript", "module":
		default:
			a.consent = append(a.consent, fmt.Sprintf("%s has type %q, so it does not run until something changes it", which, t))
		}
		for _, at := range n.Attr {
			if consentAttr.MatchString(at.Key) {
				a.consent = append(a.consent, fmt.Sprintf("%s carries %s, which a consent manager uses to hold it back", which, at.Key))
			}
		}
	}
	return a
}

// link is one <a href> on a page.
type link struct {
	node *html.Node
	href string
}

func links(doc *html.Node) []link {
	var ls []link
	for n := range doc.Descendants() {
		if n.Type == html.ElementNode && n.DataAtom == atom.A {
			if href := attr(n, "href"); href != "" {
				ls = append(ls, link{n, href})
			}
		}
	}
	return ls
}

// expectedPlacement is the placement the templates give a link, where
// they mark it: the header's call to action (.header__cta), and the
// announcement bar's button. It is "" for any other link.
func (l link) expectedPlacement() string {
	switch {
	case hasAncestorClass(l.node, "header__cta"):
		return "header"
	case hasClass(l.node, "notification-bar__cta"):
		return "announcement"
	}
	return ""
}

func hasAncestorClass(n *html.Node, class string) bool {
	for p := n.Parent; p != nil; p = p.Parent {
		if p.Type == html.ElementNode && hasClass(p, class) {
			return true
		}
	}
	return false
}

// landmarkOf names, for each placement, the landmark the counting reads it
// from (hugo/assets/ts/widgets/counting.ts, placement).
var landmarkOf = map[string]string{
	"announcement": ".notification-bar",
	"header":       "#site-header or #mobile-menu",
	"footer":       "#site-footer",
}

// placement is where on the page a link is, as the counting module tells
// it: the nearest landmark, in the contract's order.
func placement(n *html.Node, pagePath string) string {
	var inHeader, inFooter bool
	for p := n.Parent; p != nil; p = p.Parent {
		if p.Type != html.ElementNode {
			continue
		}
		if hasClass(p, "notification-bar") {
			return "announcement"
		}
		switch attr(p, "id") {
		case "site-header", "mobile-menu":
			inHeader = true
		case "site-footer":
			inFooter = true
		}
	}
	switch {
	case inHeader:
		return "header"
	case inFooter:
		return "footer"
	case pagePath == "/":
		return "homepage"
	}
	return "body"
}

// The kinds of link the counting tells apart.
const (
	kindOther = iota
	kindInstall
	kindUnclassifiable
)

// cueDevInstall is cue.dev's install page, where the site's "Get CUE"
// links lead; the counting counts a link to it as an install click, or,
// from the installation page, a handover click.
var cueDevInstall = &url.URL{Scheme: "https", Host: "cue.dev", Path: "/docs/installing-cue/"}

// sameSite returns u if it is on this site, the public one or the one the
// build is for, and nil otherwise.
func (c *config) sameSite(u *url.URL) *url.URL {
	switch {
	case u.Host == "":
		return u
	case u.Host == c.canonical.Host, c.base.Host != "" && u.Host == c.base.Host:
		return u
	}
	return nil
}

// classify tells what a click on u, from the page at pagePath, counts as,
// as hugo/assets/ts/widgets/counting.ts classifies it.
func (c *config) classify(u *url.URL, pagePath string, detours map[string]bool) (int, string) {
	if u.Host == cueDevInstall.Host && u.Path == cueDevInstall.Path {
		return kindInstall, ""
	}
	s := c.sameSite(u)
	if s == nil || c.install == "" {
		return kindOther, ""
	}
	switch {
	case s.Path == c.install && pagePath != c.install:
		return kindInstall, ""
	case detours[s.Path]:
		return kindUnclassifiable, fmt.Sprintf("it leads to the installation page through %s; link to %s itself", s.Path, c.install)
	}
	return kindOther, ""
}
