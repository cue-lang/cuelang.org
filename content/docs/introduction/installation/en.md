---
title: Installation
weight: 20
aliases:
- /docs/install/
- /download/
- /install/
- /dl/
---

{{{with _script_ "en" "HIDDEN_ set up caches"}}}
export GOMODCACHE=/caches/gomodcache
export GOCACHE=/caches/gobuild
{{{end}}}

{{<warning>}}
### Try out CUE in your browser!
You can use the latest version of CUE without installing anything -- just visit
[cue.dev/play](https://cue.dev/play/)!
{{</warning>}}

## Getting the `cue` command

This page describes two ways to get the `cue` command.
If you are not sure which to choose, get CUE from cue.dev.

<!--more-->

### CUE, from cue.dev

CUE Labs publishes CUE, the official distribution, on cue.dev, ready to install.
It is the build that CUE Labs supports.

[Get CUE from cue.dev](https://cue.dev/docs/installing-cue/)

### CUE OSS, from source

CUE OSS is the `cue` command built from CUE's Apache-2.0-licensed source,
developed in public at
[github.com/cue-lang/cue](https://github.com/cue-lang/cue).
With [Go](https://go.dev) installed, build the latest version:

{{{with script "en" "go install cmd/cue@latest"}}}
#ellipsis 0
go install cuelang.org/go/cmd/cue@latest
{{{end}}}

[This page](https://pkg.go.dev/cuelang.org/go?tab=versions)
lists the releases and pre-releases that you can specify instead of `latest`.
Specify `master` to build the development version, which changes frequently.

The [announcement on cue.dev](https://cue.dev/docs/cue-labs-distribution/)
explains why CUE Labs now publishes CUE there.
If you installed `cue` with Homebrew, from Docker Hub, or from a Linux
package,
[What changes for you](https://cue.dev/docs/cue-labs-distribution-what-changes-for-you/)
says how to proceed.

## Using the Go API

CUE's Go APIs are defined in the
[`cuelang.org/go`](https://pkg.go.dev/cuelang.org/go) module, which can be added
as a versioned dependency using Go's
[dependency management](https://go.dev/doc/modules/managing-dependencies)
workflows. All available versions are listed at
[pkg.go.dev/cuelang.org/go](https://pkg.go.dev/cuelang.org/go?tab=versions).

For example, to add a dependency on the latest version:

{{{with _script_ "en" "HIDDEN: go mod init"}}}
go mod init go.example
{{{end}}}
{{{with script "en" "go get cue"}}}
#ellipsis 0
go get cuelang.org/go@latest
{{{end}}}

## Related content

- {{< linkto/related/concept "how-cue-works-with-go" >}}
