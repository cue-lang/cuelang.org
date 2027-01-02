---
WARNING: "Code generated site_tool.cue; DO NOT EDIT."
title: "cue help get"
weight: 1000
tags:
- cue command
---
````text { title="TERMINAL" type="terminal" codeToCopy="Y3VlIGhlbHAgZ2V0" }
$ cue help get
Get downloads packages or modules for non-CUE languages
to include them in the module's cue.mod/gen directory.

Get requires an additional language field to determine for which
language definitions should be fetched. Definitions are extracted
from the source of the respective language and stored.
The specifics on how dependencies are fetched and converted vary
per language and are documented in the respective subcommands.

For information on native CUE modules:

    cue help modules

Usage:
  cue get <language> [flags] [packages]
  cue get [command]

Available Commands:
  crd         convert Kubernetes CRDs to packages in the current module
  go          add Go dependencies to the current module

Global Flags:
  -E, --all-errors[=true|false]   print all available errors
  -C, --chdir string              change working directory before running command (must be the first flag)
  -i, --ignore[=true|false]       proceed in the presence of errors

Use "cue get [command] --help" for more information about a command.
````

