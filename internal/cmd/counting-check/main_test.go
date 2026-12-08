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
	"maps"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"testing"

	"golang.org/x/net/html"
)

const (
	public  = "https://cuelang.org/"
	local   = "http://localhost:1313/"
	install = "/docs/introduction/installation/"
)

// counted is the head of a counted page, as the site's head partial
// writes it for the public site.
const counted = `<script defer data-domain=cuelang.org src=https://plausible.io/js/script.js></script>` +
	`<script>window.plausible = window.plausible || function() { (window.plausible.q = window.plausible.q || []).push(arguments) }</script>`

// pageWith is a page with the site's landmarks, the given head, and body.
func pageWith(head, body string) string {
	return `<!DOCTYPE html><html><head>` + head + `</head><body>` +
		`<div class="site"><header id="site-header" class="site__header"><nav>` +
		`<div class="header__cta"><a class="button button--skinny" href="https://cue.dev/docs/installing-cue/">Get CUE</a></div></nav></header>` +
		`<main id="site-main">` + body + `</main>` +
		`<footer id="site-footer"><a href="/about/">About</a></footer></div></body></html>`
}

// site is the smallest site that passes in public mode: the pages
// uncounted.go declares, a counted page, the install page, and a Hugo
// alias stub.
func site() map[string]string {
	return map[string]string{
		"index.html": pageWith(counted, ""),
		"docs/introduction/installation/index.html": pageWith(counted, `<p><a href="https://cue.dev/docs/installing-cue/">Get CUE from cue.dev</a></p>`),
		"golang/go.html":  `<html><head><meta name="go-import" content="cuelang.org/go git https://github.com/cue-lang/cue"><meta http-equiv="refresh" content="0; url=https://pkg.go.dev/cuelang.org/go"></head><body>Redirecting to <a href="https://pkg.go.dev/cuelang.org/go">pkg.go.dev</a></body></html>`,
		"play/index.html": `<!DOCTYPE html><html lang="en"><head><title>https://cuelang.org/docs/</title><link rel="canonical" href="https://cuelang.org/docs/"><meta name="robots" content="noindex"><meta charset="utf-8"><meta http-equiv="refresh" content="0; url=https://cuelang.org/docs/"></head></html>`,
	}
}

func write(t *testing.T, files map[string]string) string {
	t.Helper()
	dir := t.TempDir()
	for name, content := range files {
		p := filepath.Join(dir, filepath.FromSlash(name))
		if err := os.MkdirAll(filepath.Dir(p), 0o777); err != nil {
			t.Fatal(err)
		}
		if err := os.WriteFile(p, []byte(content), 0o666); err != nil {
			t.Fatal(err)
		}
	}
	return dir
}

// rules returns "rule: path" for each failure, without the details.
func rules(fs []failure) []string {
	var out []string
	for _, f := range fs {
		out = append(out, f.rule+": "+f.path)
	}
	return out
}

func TestRules(t *testing.T) {
	tests := []struct {
		name    string
		base    string            // the build's base URL; public if empty
		change  map[string]string // files added to or replacing site()'s; "" removes
		want    []string
		details []string // substrings expected in the failures' details
	}{{
		name: "a counted site passes",
	}, {
		name:   "a page without the analytics fails",
		change: map[string]string{"about/index.html": pageWith("", "")},
		want:   []string{"uncounted-page: /about/index.html"},
	}, {
		name:    "a page without the queue fails",
		change:  map[string]string{"about/index.html": pageWith(`<script defer data-domain=cuelang.org src=https://plausible.io/js/script.js></script>`, "")},
		want:    []string{"uncounted-page: /about/index.html"},
		details: []string{"queue"},
	}, {
		name:   "a page counting another domain fails",
		change: map[string]string{"about/index.html": pageWith(strings.Replace(counted, "data-domain=cuelang.org", "data-domain=cue.dev", 1), "")},
		want:   []string{"uncounted-page: /about/index.html"},
	}, {
		name:   "a static meta refresh page with a body is not a stub",
		change: map[string]string{"x/index.html": `<html><head><meta http-equiv="refresh" content="0; url=/"></head><body><a href="/">Go</a></body></html>`},
		want:   []string{"uncounted-page: /x/index.html"},
	}, {
		name:    "analytics held back by type fails",
		change:  map[string]string{"about/index.html": pageWith(strings.Replace(counted, "<script defer", `<script type="text/plain" defer`, 1), "")},
		want:    []string{"consent-blocks-counting: /about/index.html"},
		details: []string{`"text/plain"`},
	}, {
		name:    "analytics held back by a consent attribute fails",
		change:  map[string]string{"about/index.html": pageWith(strings.Replace(counted, "<script defer", `<script data-cookieyes="cookieyes-analytics" defer`, 1), "")},
		want:    []string{"consent-blocks-counting: /about/index.html"},
		details: []string{"data-cookieyes"},
	}, {
		name: "a page of the redirect layout is not counted",
		change: map[string]string{"docs/integration/json/index.html": `<!DOCTYPE html><html lang="en"><meta charset="utf-8"><title>Redirecting...</title>` +
			`<link rel="canonical" href="/docs/concept/how-cue-works-with-json/"><script>location="\/docs\/concept\/how-cue-works-with-json\/"</script>` +
			`<meta http-equiv="refresh" content="0; url=/docs/concept/how-cue-works-with-json/"><meta name="robots" content="noindex">` +
			`<h1>Redirecting...</h1><a href="/docs/concept/how-cue-works-with-json/">Click here if you are not redirected</a></html>`},
	}, {
		name:   "a declaration that matches nothing fails",
		change: map[string]string{"golang/go.html": ""},
		want:   []string{"stale-declaration: golang/go.html"},
	}, {
		name: "a local build without analytics passes",
		base: local,
		change: map[string]string{
			"index.html": pageWith("", ""),
			"docs/introduction/installation/index.html": pageWith("", ""),
		},
	}, {
		name: "a local build with analytics fails",
		base: local,
		change: map[string]string{
			"docs/introduction/installation/index.html": pageWith("", ""),
			"about/index.html":                          pageWith("", `<script>plausible('x')</script>`),
		},
		want: []string{
			"counting-outside-production: /about/index.html",
			"counting-outside-production: /index.html",
		},
	}, {
		name: "a link to the install page through an alias fails",
		change: map[string]string{
			"install/index.html": `<!DOCTYPE html><html><head><title>x</title><meta http-equiv="refresh" content="0; url=/docs/introduction/installation/"></head></html>`,
			"about/index.html":   pageWith(counted, `<a href="/install/">Install</a>`),
		},
		want:    []string{"unclassifiable-link: /about/index.html"},
		details: []string{"through /install/"},
	}, {
		name: "a link to the install page through a redirect fails",
		change: map[string]string{
			"_redirects":       "/get-cue /docs/introduction/installation/ 301!\n",
			"about/index.html": pageWith(counted, `<a href="/get-cue">Install</a>`),
		},
		want: []string{"unclassifiable-link: /about/index.html"},
	}, {
		name: "the header's Get CUE button outside the header fails",
		change: map[string]string{"about/index.html": strings.Replace(pageWith(counted, ""),
			`<header id="site-header" class="site__header">`, `<header class="site__header">`, 1)},
		want:    []string{"missing-landmark: /about/index.html"},
		details: []string{`in "body"`},
	}, {
		name: "the announcement button outside the bar fails",
		change: map[string]string{"about/index.html": pageWith(counted,
			`<div class="banner"><a class="notification-bar__cta" href="https://cue.dev/docs/installing-cue/">Get CUE</a></div>`)},
		want: []string{"missing-landmark: /about/index.html"},
	}, {
		name: "the announcement button in the bar passes",
		change: map[string]string{"about/index.html": strings.Replace(pageWith(counted, ""), `<nav>`,
			`<div class="notification-bar"><a class="notification-bar__cta" href="https://cue.dev/docs/installing-cue/">Get CUE</a></div><nav>`, 1)},
	}}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			files := site()
			for name, content := range tt.change {
				if content == "" {
					delete(files, name)
				} else {
					files[name] = content
				}
			}
			base := tt.base
			if base == "" {
				base = public
			}
			c, err := newConfig(base, public, install)
			if err != nil {
				t.Fatal(err)
			}
			got, err := check(write(t, files), c)
			if err != nil {
				t.Fatal(err)
			}
			if g := rules(got); !slices.Equal(g, tt.want) {
				t.Errorf("failures:\n got %q\nwant %q\n(%v)", g, tt.want, got)
			}
			for _, d := range tt.details {
				if !slices.ContainsFunc(got, func(f failure) bool { return strings.Contains(f.detail, d) }) {
					t.Errorf("no failure's detail mentions %q: %v", d, got)
				}
			}
		})
	}
}

func TestExitStatus(t *testing.T) {
	dir := write(t, site())
	if got := run([]string{"-base-url", public, "-canonical", public, "-install", install, dir}); got != 0 {
		t.Errorf("a counted site: exit %d, want 0", got)
	}
	files := site()
	files["about/index.html"] = pageWith("", "")
	dir = write(t, files)
	if got := run([]string{"-base-url", public, "-canonical", public, dir}); got != 1 {
		t.Errorf("an uncounted page: exit %d, want 1", got)
	}
	if got := run([]string{"-canonical", public, dir}); got != 2 {
		t.Errorf("no -base-url: exit %d, want 2", got)
	}
}

// TestHrefs runs the shared href fixture (testdata/hrefs.txt), which the
// browser test of the counting module also reads, through the check's
// classification and placement.
func TestHrefs(t *testing.T) {
	f, err := os.Open("testdata/hrefs.txt")
	if err != nil {
		t.Fatal(err)
	}
	defer f.Close()
	c, err := newConfig(public, public, install)
	if err != nil {
		t.Fatal(err)
	}
	kinds := map[int]string{kindOther: "none", kindInstall: "install", kindUnclassifiable: "unclassifiable"}
	s := bufio.NewScanner(f)
	n := 0
	for s.Scan() {
		line := strings.TrimSpace(s.Text())
		if line == "" || strings.HasPrefix(line, "#") {
			continue
		}
		fields := strings.Fields(line)
		if len(fields) != 4 {
			t.Fatalf("hrefs.txt: %q: want page, landmark, href, expected", line)
		}
		pagePath, landmark, href, want := fields[0], fields[1], fields[2], fields[3]
		n++
		u, err := mustParse(pagePath).Parse(href)
		if err != nil {
			t.Fatal(err)
		}
		kind, _ := c.classify(u, pagePath, nil)
		got := kinds[kind]
		switch kind {
		case kindInstall:
			got += "/" + placement(landmarkNode(t, landmark), pagePath)
		}
		if got != want {
			t.Errorf("hrefs.txt: page %s, %s, %s: got %s, want %s", pagePath, landmark, href, got, want)
		}
	}
	if err := s.Err(); err != nil {
		t.Fatal(err)
	}
	if n == 0 {
		t.Fatal("hrefs.txt has no cases")
	}
}

// landmarkNode returns a link inside the named landmark: one of the
// contract's selectors, or "main" for none.
func landmarkNode(t *testing.T, landmark string) *html.Node {
	wrap := map[string]string{
		"#site-header":      `<header id="site-header"><a href="#">x</a></header>`,
		"#mobile-menu":      `<div id="mobile-menu"><a href="#">x</a></div>`,
		"#site-footer":      `<footer id="site-footer"><a href="#">x</a></footer>`,
		".notification-bar": `<div class="notification-bar"><a href="#">x</a></div>`,
		"main":              `<main><footer class="docs-adapted-from"><a href="#">x</a></footer></main>`,
	}[landmark]
	if wrap == "" {
		t.Fatalf("hrefs.txt: unknown landmark %q; want one of %v", landmark,
			slices.Sorted(maps.Keys(map[string]bool{"#site-header": true, "#mobile-menu": true, "#site-footer": true, ".notification-bar": true, "main": true})))
	}
	doc, err := html.Parse(strings.NewReader("<html><body>" + wrap + "</body></html>"))
	if err != nil {
		t.Fatal(err)
	}
	return links(doc)[0].node
}
