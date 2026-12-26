package site
{
	content: {
		docs: {
			reference: {
				command: {
					"cue-help-import": {
						page: {
							cache: {
								multi_step: {
									hash:       "ANNBA6B55GD7QNKIO8U0DA0J6JN2IGN3IHTIHVKK7MJQLISDGB90===="
									scriptHash: "VNE4S85LVBUG34IQIUKSLG41AF0IORGII4D64IPTD2B00KVTAIIG===="
									steps: [{
										doc:      ""
										cmd:      "export PATH=/cues/v0.19.0-0.dev.0.20261225232148-95018159ac01:$PATH"
										exitCode: 0
										output:   ""
									}, {
										doc:      ""
										cmd:      "cue help import"
										exitCode: 0
										output: """
												import converts other formats, like JSON and YAML to CUE files

												Files can either be specified explicitly, or inferred from the
												specified packages. Within packages, import only looks for JSON,
												YAML and TOML files by default (see the "filetypes" help topic for
												more info). This behavior can be overridden by specifying one of
												the following modes:

												   Mode       Extensions
												   json       Look for JSON files (.json .jsonl .ndjson).
												   yaml       Look for YAML files (.yaml .yml).
												   toml       Look for TOML files (.toml).
												   text       Look for text files (.txt).
												   binary     Look for files with extensions specified by --ext
												              and interpret them as binary.
												   jsonschema Interpret JSON, YAML or CUE files as JSON Schema.
												   openapi    Interpret JSON, YAML or CUE files as OpenAPI.
												   auto       Look for JSON or YAML files and interpret them as
												              data, JSON Schema, or OpenAPI, depending on
												              existing fields.
												   data       Look for JSON or YAML files and interpret them
												              as data.
												   proto      Convert Protocol buffer definition files and
												              transitive dependencies.

												Without the --ext flag, modes only select files, which are interpreted as in
												auto mode, the default; only the data mode never detects schemas. To read a
												schema without marker fields, use a qualifier such as "jsonschema:".

												When a mode is combined with --ext, matched files are interpreted as the mode
												says, and modes which name a format read them as data in that format. Others
												use the format implied by the extension, or YAML for text files and unknown
												extensions. Qualifiers take precedence over the mode.

												The --name flag selects which files to import from directories by matching
												a regular expression against their paths, taking precedence over the
												extensions implied by the mode and --ext. Files given explicitly as arguments
												are always imported.

												auto mode

												In auto mode, data files are interpreted based on some marker
												fields. JSON Schema is identified by a top-level "$schema" field
												with a URL of the form "https?://json-schema.org/.*schema#?".
												OpenAPI is identified by the existence of a top-level field
												"openapi", which must have a major semantic version of 3, and
												the info.title and info.version fields.


												proto mode

												Proto mode converts .proto files containing Protocol Buffer
												definitions to CUE. The -I defines the path for includes. The
												module root is added implicitly if it exists.

												The package name for a converted file is derived from the
												go_package option. It can be overridden with the -p flag.

												A module root must be specified if a .proto file includes other
												files within the module. Files included from outside the module
												are also imported and stored within the cue.mod directory. The
												import path is defined by either the go_package option or, in the
												absence of this option, the googleapis.com/<proto package>
												convention.

												The following command imports all .proto files in all
												subdirectories as well as all dependencies.

												   cue import proto -I ../include ./...

												The module root is implicitly added as an import path.


												Binary mode

												Loads matched files as binary.


												JSON/YAML mode

												The -f option allows overwriting of existing files. This only
												applies to files generated for explicitly specified files or
												files contained in explicitly specified packages.

												Use the -R option in addition to overwrite files generated for
												transitive dependencies (files written to cue.mod/gen/...).

												The -n option is a regexp used to filter file names in the
												matched package directories.

												The -I flag is used to specify import paths for proto mode.
												The module root is implicitly added as an import if it exists.

												Examples:

												  # Convert individual files:
												  $ cue import foo.json bar.json  # create foo.cue and bar.cue

												  # Convert all json files in the indicated directories:
												  $ cue import json ./...

												The "flags" help topic describes how to assign values to a
												specific path within a CUE namespace. Some examples of that:

												Examples:

												  $ cat <<EOF > foo.yaml
												  kind: Service
												  name: booster
												  EOF

												  # include the parsed file at the root of the CUE file:
												  $ cue import foo.yaml
												  $ cat foo.cue
												  kind: "Service"
												  name: "booster"

												  # include the import config at the mystuff path,
												  # using -f to overwrite the existing foo.cue
												  $ cue import -f -l '"mystuff"' foo.yaml
												  $ cat foo.cue
												  mystuff: {
												      kind: "Service"
												      name: "booster"
												  }

												  # append another object to the input file
												  $ cat <<EOF >> foo.yaml
												  ---
												  kind: Deployment
												  name: booster
												  replicas: 1
												  EOF

												  # base the path values on the input
												  $ cue import -f -l 'strings.ToLower(kind)' -l name foo.yaml
												  $ cat foo.cue
												  service: booster: {
												      kind: "Service"
												      name: "booster"
												  }
												  deployment: booster: {
												      kind:     "Deployment"
												      name:     "booster"
												      replicas: 1
												  }

												  # base the path values on the input and file name
												  $ cue import -f --with-context -l 'path.Base(filename)' -l data.kind foo.yaml
												  $ cat foo.cue
												  "foo.yaml": Service: {
												      kind: "Service"
												      name: "booster"
												  }
												  "foo.yaml": Deployment: {
												      kind:     "Deployment"
												      name:     "booster"
												      replicas: 1
												  }

												  # include all files as list elements
												  $ cue import -f --list foo.yaml
												  $ cat foo.cue
												  [{
												      kind: "Service"
												      name: "booster"
												  }, {
												      kind:     "Deployment"
												      name:     "booster"
												      replicas: 1
												  }]

												  # collate files with the same path into a list
												  $ cue import -f --list -l 'strings.ToLower(kind)' foo.yaml
												  $ cat foo.cue
												  service: [{
												      kind: "Service"
												      name: "booster"
												  }]
												  deployment: [{
												      kind:     "Deployment"
												      name:     "booster"
												      replicas: 1
												  }]


												Embedded data files

												The --recursive or -R flag enables the parsing of fields that are string
												representations of data formats themselves. A field that can be parsed is
												replaced with a call encoding the data from a structured form that is placed
												in a sibling field.

												It is also possible to recursively hoist data formats:

												Example:
												  $ cat <<EOF > example.json
												  {
												      "a": {
												          "data": "{ \\"foo\\": 1, \\"bar\\": 2 }"
												      }
												  }
												  EOF

												  $ cue import -R example.json
												  $ cat example.cue
												  import "encoding/json"

												  a: {
												      data: json.Marshal(_cue_data)
												      let _cue_data = {foo: 1, bar: 2}
												  }

												Usage:
												  cue import [flags] [mode] [inputs]

												Flags:
												      --dry-run[=true|false]        show what files would be created
												      --ext stringArray             match files with these extensions
												      --files[=true|false]          split multiple entries into different files
												  -f, --force[=true|false]          overwrite existing regular files
												      --language-version string     fallback language version for input outside a module (for example, v0.17.0)
												      --list[=true|false]           concatenate multiple objects into a list
												      --merge[=true|false]          merge non-CUE files (default true)
												  -n, --name string                 regular expression to match the paths of files to import from directories
												  -o, --outfile string              filename or - for stdout with optional file prefix (run 'cue help filetypes' for more info)
												  -p, --package string              package name for non-CUE files and CUE output
												  -l, --path stringArray            CUE expression for single path component (see 'cue help flags' for details)
												      --proto_enum string           mode for rendering enums (int|json) (default "int")
												  -I, --proto_path stringArray      paths in which to search for imports
												  -R, --recursive[=true|false]      recursively parse string values
												  -d, --schema stringArray          expression to select schema for evaluating values in non-CUE files
												      --with-context[=true|false]   import as object with contextual data (see 'cue help flags' for details)

												Global Flags:
												  -E, --all-errors[=true|false]   print all available errors
												  -C, --chdir string              change working directory before running command (must be the first flag)
												  -i, --ignore[=true|false]       proceed in the presence of errors

												"""
									}]
								}
							}
						}
					}
				}
			}
		}
	}
}
