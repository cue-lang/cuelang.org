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

// uncounted declares the published HTML pages that are left out of the
// analytics on purpose, each with its reason. counting-check fails the
// public build on any other uncounted page, and on an entry that matches no
// page.
//
// A pattern is a path relative to the site root, matched as path.Match
// does; a final /** matches everything below a directory.
//
// Redirects need no entry: Hugo's alias stubs (a meta refresh, no script,
// an empty body) and pages of the redirect layout (a meta refresh to where
// their canonical link names) are recognized by their shape.
var uncounted = []declaration{{
	pattern: "golang/go.html",
	reason:  "Go module metadata (go-import) for cuelang.org/go, read by the go command, not by people",
}}
