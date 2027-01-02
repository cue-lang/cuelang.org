---
WARNING: "Code generated site_tool.cue; DO NOT EDIT."
title: "cue help mod publish"
weight: 1000
tags:
- cue command
- modules
---
````text { title="TERMINAL" type="terminal" codeToCopy="Y3VlIGhlbHAgbW9kIHB1Ymxpc2g=" }
$ cue help mod publish
Publish the current module to an OCI registry. It consults
$CUE_REGISTRY to determine where the module should be published (see
"cue help environment" for details). The module must be tidy (see
"cue help mod tidy"), and, unless its source kind is "self", its VCS
state must be clean.

Symbolic links are not published; a warning lists any left out.

When the --dry-run flag is specified, nothing will actually be written
to a registry, but all other checks will take place.

The --json flag can be used to find out more information about the upload.

The --out flag can be used to write the module's contents to a directory
in OCI Image Layout format. See this link for more details on the format:
https://github.com/opencontainers/image-spec/blob/8f3820ccf8f65db8744e626df17fe8a64462aece/image-layout.md

Usage:
  cue mod publish <version> [flags]

Flags:
  -n, --dry-run[=true|false]   only run simulation
      --json[=true|false]      print verbose information in JSON format (implies --dry-run)
      --out string             write module contents to specified directory in OCI Image Layout format (implies --dry-run)

Global Flags:
  -E, --all-errors[=true|false]   print all available errors
  -C, --chdir string              change working directory before running command (must be the first flag)
  -i, --ignore[=true|false]       proceed in the presence of errors
````

## Related content

- {{< linkto/related/reference "command/cue-help-environment" >}}
