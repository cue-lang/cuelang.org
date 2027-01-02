package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-data-validation": {
					page: {
						cache: {
							upload: {
								"data: alex":                    "JROM1BwSKb88Fdsxp8ovRuDp1l/4ZOdyWeh7/rUNf5g="
								"data: bryn (broken)":           "LMO2rg1ULbTFqN8TK8gbW/VsW5vhNQ0WlLpcUwDCb4E="
								"data: charlie":                 "6Z8BL8NMKl037pcZ6J/fc6sO8wU1aY+XbjBK5gAPck0="
								"schema: CUE":                   "hkI2/D4senr6Puue8tbv94cKufh/PpL/qYCLnVKejjg="
								"data: bryn (fixed)":            "wqMir6PaddnZqUIxlKMrd3e2QN6ni2esaoiWkKzhTtQ="
								"data: alex (reminder)":         "s2q61H8kN4QfJRVKiMYeL/YI29Clr2ystc3t8CWAIaU="
								"data: bryn (reminder)":         "DLUChbfqTaLV1AZluFkANsD6jbPOsweb2+b7nub5Fhc="
								"data: charlie (reminder)":      "HciNpXCjTfmV+hT4Fcw6MAL+0je5eMj3Snx66mo/Tzw="
								"schema: CUE (reminder)":        "2YP+dMCDykv2qYOqCQUSvhVF6y29zFIf8kgIfjT+2Fc="
								"policy: CUE (too restrictive)": "hGLkvpDRgnSsAsbVaLsugma5tUEq7MuzYB7mLtfX7QY="
								"policy: CUE (correct)":         "hfTzwWsUNcFmLnIdGY7YmeZACHUpLvGdC9rT3QsWjY8="
								"schema.proto":                  "fHdbV4x/uHzRT2qA0cUp6o7NhW+p7JjKYNqe4psZ0Nw="
								"schema.json":                   "eUeLCNFhLjzFziuyToV8mWLHyHQBfmzaPm/xvHllvgs="
								"policy.cue":                    "ffhKiToCM8FERgIqVbagF2kObb6mqBBj/KJVtFphSJ0="
								"data.yml (broken)":             "Qv44eqEUzlL0R0RySXEvHjmyyI1hx6jO3YJEvc+WEjY="
								"data.yml (fixed)":              "7N7uXz0WB8SRn7dPf2OM4fxkQJ1UOF4JHCQJBEdRcf0="
							}
							code: {
								constraints: "jv4KnZNlYxp6ap2dltTPPW6D5xFNVP93ucC119tJbYM="
								definition:  "6z/9OWujegbENYXH05mXeEhJYQ0u8F/OAuNLr+04vrc="
							}
							multi_step: {
								hash:       "JQIG1EDCPSUPG20B9T0QAT96L90HNL1RVP03OK2PGJ3O2RB4U940===="
								scriptHash: "I810RVUS4KMU003KOBIBKJ0OSCMTLPSLOID2M86CFKAO5BUPA5GG===="
								steps: [{
									doc:      ""
									cmd:      "cue vet -c . alex.json bryn.json charlie.yaml"
									exitCode: 1
									output: """
											height: conflicting values "2" and int (mismatched types string and int):
											    ./bryn.json:4:15
											    ./schema.cue:5:10

											"""
								}, {
									doc:      ""
									cmd:      "cue vet -c . alex.json bryn.json charlie.yaml"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue vet -c . alex.json bryn.json charlie.yaml"
									exitCode: 1
									output: """
											type: 2 errors in empty disjunction:
											type: conflicting values "cat" and "goldfish":
											    ./bryn.json:3:13
											    ./policy.cue:3:18
											type: conflicting values "dog" and "goldfish":
											    ./bryn.json:3:13
											    ./policy.cue:3:10
											height: invalid value 2 (out of bound >10):
											    ./policy.cue:4:10
											    ./bryn.json:4:15

											"""
								}, {
									doc:      ""
									cmd:      "cue vet -c . alex.json bryn.json charlie.yaml"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "rm -f *.cue *.yml *.yaml *.json"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue vet -c policy.cue schema.proto schema.json data.yml -d '#ExampleType'"
									exitCode: 1
									output: """
											aBool: conflicting values "this is not a boolean value" and bool (mismatched types string and bool):
											    ./data.yml:4:8
											    ./schema.proto:5:3
											aString: invalid value "Doesn't start with 'Multiplication', and doesn't contain the square of anInt" (does not satisfy strings.Contains("25")):
											    ./policy.cue:6:12
											    ./data.yml:1:10
											    ./policy.cue:6:29
											    ./schema.json:9:22
											    ./schema.proto:2:3
											aString: invalid value "Doesn't start with 'Multiplication', and doesn't contain the square of anInt" (out of bound =~"^Multiplication"):
											    ./schema.json:9:22
											    ./data.yml:1:10
											    ./policy.cue:6:12
											    ./schema.proto:2:3
											anInt: incompatible integer bounds >99.0 and <100:
											    ./schema.json:14:22
											    ./policy.cue:9:10

											"""
								}, {
									doc:      ""
									cmd:      "cue vet -c policy.cue schema.proto schema.json data.yml -d '#ExampleType'"
									exitCode: 0
									output:   ""
								}]
							}
						}
					}
				}
			}
		}
	}
}
