package site
{
	content: {
		docs: {
			reference: {
				command: {
					"cue-help-filetypes": {
						page: {
							cache: {
								multi_step: {
									hash:       "OE24PHIV0NOVQ7I7B0ISS0AOE47ES47A6J46M184U7TK96BNJNH0===="
									scriptHash: "FMG0R5CK20CLA5Q7MK0CL4R5ESIF0FE17FKORSGRLC3O72DSV500===="
									steps: [{
										doc:      ""
										cmd:      "export PATH=/cues/v0.19.0-0.dev.0.20261225232148-95018159ac01:$PATH"
										exitCode: 0
										output:   ""
									}, {
										doc:      ""
										cmd:      "cue help filetypes"
										exitCode: 0
										output: """
												The cue tool supports the following file types:

												    Tag         Extensions      Description
												    cue         .cue            CUE source files.
												    json        .json           JSON files.
												    yaml        .yaml/.yml      YAML files.
												    toml        .toml           TOML files
												    ini         .ini            INI files.
												    jsonl       .jsonl/.ndjson  Line-separated JSON values.
												    jsonschema                  JSON Schema.
												    openapi                     OpenAPI schema.
												\tpb                          Use Protobuf mappings (e.g. json+pb)
												    textproto    .textproto     Text-based protocol buffers.
												    proto        .proto         Protocol Buffer definitions.
												    go           .go            Go source files.
												    text         .txt           Raw text file; the evaluated value
												                                must be of type string.
												    binary                      Raw binary file; the evaluated value
												                                must be of type string or bytes.

												OpenAPI, JSON Schema and Protocol Buffer definitions are
												always interpreted as schema. CUE and Go are interpreted as
												schema by default, but may be selected to operate in data mode.
												JSON, YAML and TOML are interpreted as data, except for files
												marked as JSON Schema or OpenAPI; see "auto mode" in
												"cue help import". Use a qualifier like "json:" or "data:" to
												always read data.

												The cue tool will infer a file's type from its extension by
												default. The user may override this behavior by using qualifiers.
												A qualifier takes the form

												\t<tag>{'+'<tag>}':'

												For instance,

												\tcue eval json: foo.data

												specifies that 'foo.data' should be read as a JSON file. File
												formats that do not have a default extension may be represented
												in any data format using the same notation:

												\tcue def jsonschema: bar.cue foo.yaml openapi+yaml: baz.def

												interprets the files bar.cue and foo.yaml as data in the
												respective formats encoding a JSON Schema, while 'baz.def' is
												defined to be a YAML file whose contents encode OpenAPI
												definitions.

												A qualifier applies to all files following it on the command line
												until the next qualifier. The cue tool does not allow a ':' in
												relative filenames.

												The following tags can be used in qualifiers to further
												influence input or output. For input these act as
												restrictions, validating the input. For output these act
												as filters, showing only the requested data and picking
												defaults as requested.

												    Tag         Description
												    data        Require concrete input and output that does
												                not require any evaluation.
												    graph       Like data, but allow references.
												    schema      Export data and definitions.

												The following tags are only valid in combination with other tags,
												and influence the functioning of the codec. The tag they are
												valid with is mentioned in parentheses at the end.

												    strictFeatures  report errors for lossy mappings. (jsonschema)
												    strictKeywords  report errors for unknown keywords (jsonschema)
												    strict          report errors for either of the above (jsonschema)
												    openOnlyWhenExplicit
												                    require a schema to be explicitly opened before a
												                    ... will be added to a struct (jsonschema)

												    allSchemas      emit an entry under components.schemas for every
												                    top-level schema, even when unreferenced (openapi)

												    indentSequences
												                    indent sequence elements relative to their
												                    enclosing mapping key; true by default (yaml)

												    flavor=<name>   read or write INI as the named tool does: git
												                    for git-config, python for Python's configparser,
												                    systemd for systemd unit files, or windows for
												                    the Windows profile API (ini)

												Many commands also support the --out and --outfile/-o flags.
												The --out flag specifies the output type using a qualifier
												(without the ':'). The -o flag specifies an output file
												possibly prefixed with a qualifier.

												Note that the jsonschema output type may produce different schemas from
												release to release as generation improves.

												Note that ini is currently experimental: its flavors, the CUE it
												decodes to, and the INI it encodes to may change from release to
												release.

												Examples:

												# Interpret bar.cue and foo.yaml as OpenAPI data.
												$ cue def openapi: bar.cue foo.yaml

												# Write a CUE package as OpenAPI encoded as YAML, using
												# an alternate file extension.
												$ cue def -o openapi+yaml:foo.openapi

												# Print the data for the current package as YAML.
												$ cue export --out=yaml

												# Print the string value of the "name" field as a string.
												$ cue export -e name --out=text

												# Write the string value of the "name" field to a text file.
												$ cue export -e name -o=foo.txt

												# Write the string value of the "name" field to a file foo.
												$ cue export -e name -o=text:foo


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
