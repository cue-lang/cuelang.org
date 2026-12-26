package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-data-validation": {
					page: {
						cache: {
							upload: {
								"data: alex":                    "4W6ZLDA9HdIexCbifffDMpf1g7UroRWZ+AsVzOidI/8="
								"data: bryn (broken)":           "mdUYY/EYbxbWb58VvqnMUx8ynPXiO4cnFqVlop4BE3E="
								"data: charlie":                 "T2ebwoX15y/bqBSPtjZcZGCkNMvYFv6g8Z6sEk04/+U="
								"schema: CUE":                   "nWyrSL2H1PYd3xZYfTv1JII1rWqVu8uxkIxRaHb+j6c="
								"data: bryn (fixed)":            "Vx5m4Oon3pWG9udy5LZtVQc9mT817jrOPd2V4yN8xA0="
								"data: alex (reminder)":         "9UxTbMMKxWFNTDJ1dIcAT5d1EPJsLfIBDVw2h0XO6YY="
								"data: bryn (reminder)":         "SKM+sRTkpx/s4c/X+ghx154OB6gBfJzFu4DJoyhoxHw="
								"data: charlie (reminder)":      "C1OXX8sm1qWn1PnAGTgxeBNNdmhLmL7MMc3t/2+EDkw="
								"schema: CUE (reminder)":        "Xz2kz/3Ra/U7iHQUoqH14b4bLopQ3BTzAIBBpZfLbZw="
								"policy: CUE (too restrictive)": "/Yrw1BvuS+5SsiPPjO/dxud+rpofHhml4jlKXvW5Gdg="
								"policy: CUE (correct)":         "3yedYvnThPNWD5h0He6oUWCJMwkozjNLXjLk+5QK5F0="
								"schema.proto":                  "8Bj5YWajf5aR4H2lqRupOjeQlK5NusTICrSmiFs18ug="
								"schema.json":                   "ZdtLIJRDFhbkX7U/t9W3hILdjTZ6IyMdmiyUh9dy/s8="
								"policy.cue":                    "deRpvzfQIKT46iUx1D8bGGJmh+AtfxPKQXBt7o+4oTI="
								"data.yml (broken)":             "fjpA9INqCTNjkESQiZS4Q4nMVtdkeGHrYGIqY6bp3C0="
								"data.yml (fixed)":              "reCD5JpSloNk1l9qqPVPLAoOQq78D3rlaxNSbzHSI+c="
							}
							code: {
								constraints: "bA6Bbzi5SD94ifpBp6J6x8Fcu529vsNe06jj2OAuzpc="
								definition:  "4sJ+r3TVgvE1w9qgyZbgFxkrhNwr/GRti82xIuSB0X0="
							}
							multi_step: {
								hash:       "0RCL6F1NH8H5BKSHF40ABD258NM62AFRNG6H0MU6D5HELL4S1OTG===="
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
