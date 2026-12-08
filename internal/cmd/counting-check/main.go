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

// Command counting-check fails a build whose published site would count
// visitors wrongly.
//
// Usage:
//
//	cd internal/cmd/counting-check && go run . -base-url URL -canonical URL [-install PATH] DIR
//
// It is a module of its own, so that its dependency on golang.org/x/net
// stays out of the site's go.mod, which the preprocessor's page caches are
// keyed on.
//
// DIR is the built site, _public. The build is the public site when its
// base URL is the canonical one, which is the test the site's templates
// use to load the analytics. In the public site, every HTML page must be
// counted, unless it is declared in uncounted.go or is a redirect,
// and nothing may make the counting wait on consent. In every other
// build, no page may send anything to the analytics. In every build,
// every link to an install page must be one the click counting
// (hugo/assets/ts/widgets/counting.ts) can classify, and the install
// links the templates place in the header or the announcement bar must be
// inside the landmark that the counting reads their placement from.
//
// Each failure is printed as "rule: path[: detail]". The command exits 0
// when there is none, 1 when there is any, and 2 when it is misused.
package main

import (
	"flag"
	"fmt"
	"net/url"
	"os"
	"strings"
)

func main() {
	os.Exit(run(os.Args[1:]))
}

func run(args []string) int {
	fs := flag.NewFlagSet("counting-check", flag.ContinueOnError)
	baseURL := fs.String("base-url", "", "the build's base URL")
	canonical := fs.String("canonical", "", "the public site's URL (canonicalUrlPrefix)")
	install := fs.String("install", "", "the installation page's path")
	fs.Usage = func() {
		fmt.Fprintln(os.Stderr, "usage: counting-check -base-url URL -canonical URL [-install PATH] DIR")
	}
	if err := fs.Parse(args); err != nil {
		return 2
	}
	if fs.NArg() != 1 || *baseURL == "" || *canonical == "" {
		fs.Usage()
		return 2
	}
	c, err := newConfig(*baseURL, *canonical, *install)
	if err != nil {
		fmt.Fprintf(os.Stderr, "counting-check: %v\n", err)
		return 2
	}
	failures, err := check(fs.Arg(0), c)
	if err != nil {
		fmt.Fprintf(os.Stderr, "counting-check: %v\n", err)
		return 1
	}
	for _, f := range failures {
		fmt.Fprintln(os.Stderr, f)
	}
	if len(failures) > 0 {
		fmt.Fprintf(os.Stderr, "counting-check: %d failure(s); see "+
			"internal/cmd/counting-check/main.go for each rule, and declare a page "+
			"that is uncounted on purpose in internal/cmd/counting-check/uncounted.go\n", len(failures))
		return 1
	}
	return 0
}

// config is what the check knows about the build.
type config struct {
	base      *url.URL // the build's base URL
	canonical *url.URL // the public site's URL
	public    bool     // whether this is the public site's build
	domain    string   // the analytics domain, the canonical host
	install   string   // the installation page's path, or ""
}

func newConfig(baseURL, canonical, install string) (*config, error) {
	c := &config{install: install}
	var err error
	if c.base, err = url.Parse(baseURL); err != nil {
		return nil, fmt.Errorf("-base-url: %v", err)
	}
	if c.canonical, err = url.Parse(canonical); err != nil || c.canonical.Host == "" {
		return nil, fmt.Errorf("-canonical %q is not an absolute URL", canonical)
	}
	c.public = strings.TrimSuffix(baseURL, "/") == strings.TrimSuffix(canonical, "/")
	c.domain = c.canonical.Hostname()
	return c, nil
}

// failure is one broken rule on one page.
type failure struct {
	rule, path, detail string
}

func (f failure) String() string {
	if f.detail == "" {
		return f.rule + ": " + f.path
	}
	return f.rule + ": " + f.path + ": " + f.detail
}
