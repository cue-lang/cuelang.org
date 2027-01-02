---
WARNING: "Code generated site_tool.cue; DO NOT EDIT."
title: "cue help fmt"
weight: 1000
tags:
- cue command
---
````text { title="TERMINAL" type="terminal" codeToCopy="Y3VlIGhlbHAgZm10" }
$ cue help fmt
fmt rewrites CUE files in the standard format.

Arguments are interpreted as import paths (see 'cue help inputs') and all CUE files
in them are formatted, including those behind build attributes or without package names.

Use --files to treat arguments as paths to files or directories to recursively format.
--files cannot be combined with --language-version.
Directories named "cue.mod" and those beginning with "." and "_" are skipped unless
given as explicit arguments.

Examples:

  # Format stdin
  cue fmt -

  # Fail with a diff if a subset of packages needs formatting
  cue fmt --check --diff ./foo/...

  # Fail with a list of files if any CUE file in a whole repository needs formatting
  cue fmt --check --files .

Usage:
  cue fmt [flags] [inputs]

Flags:
      --check[=true|false]        exits with non-zero status if any files are not formatted
  -d, --diff[=true|false]         display diffs instead of rewriting files
      --files[=true|false]        treat arguments as paths to files or directories to recursively format
      --language-version string   fallback language version for input outside a module (for example, v0.17.0)
  -s, --simplify[=true|false]     simplify output

Global Flags:
  -E, --all-errors[=true|false]   print all available errors
  -C, --chdir string              change working directory before running command (must be the first flag)
  -i, --ignore[=true|false]       proceed in the presence of errors
````

