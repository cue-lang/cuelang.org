package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-data-validation": {
					page: {
						cache: {
							upload: {
								"data: alex":                    "hV6qHZBu0O6HBONEmTzLI8unaFzeORuC5p5DsaEjk2I="
								"data: bryn (broken)":           "eGjq02tfSLx7ohovVuY997dvWKHjg2qMA8Wc0vbQACw="
								"data: charlie":                 "qUQ7JTutGtQEd/uWSDbx0LaLNocyl10c9p54YCKUl7U="
								"schema: CUE":                   "ApQXa4GxR13wgP/8wbJvZjdPSUWYB1A407ELwJ101T8="
								"data: bryn (fixed)":            "Yw52T4CGW5uOllGGE6A3SG2/XubFWlMeRSqdHbQ2o5E="
								"data: alex (reminder)":         "epUQv8Z4LFE+kTdvhnu/Hf/3sxV73sNB5jAOUT+Vuig="
								"data: bryn (reminder)":         "yWR6eqiTNEvwPm5CYi1hD53r9qd+eRiDKoWY+TqXkzw="
								"data: charlie (reminder)":      "t/E93VKqPa0myLgCPYJU4FcgsVDfNuo60Js70nFLVVU="
								"schema: CUE (reminder)":        "O0HQn6sJ4Jbis8JzMw+Ec44gEk0TIsbXLGT718HcUQU="
								"policy: CUE (too restrictive)": "SbiUtSDYFrpCs3AC37v3ImwZjHdBLrp8hszG3tVo54s="
								"policy: CUE (correct)":         "kK6XZ56fu3/Yul5mYA27FaxrS4+/pUXoL6JUf284BBI="
								"schema.proto":                  "dExyDZqkmX5y0ct5kiCGXxMRIiOvJLcjBPWCwk6EkR8="
								"schema.json":                   "esc6/J6Y6jrsTjRci2PoQibDK9h87TgCKuPGB7D764k="
								"policy.cue":                    "JkYdb7oKgpz/f7ywaEjfk5xZ4nkC4yMHhOXuBbgBwgI="
								"data.yml (broken)":             "2lUg/Gh6Zse9pYH+0BrX7gkFB/pkIssIck9gVE8Xj7E="
								"data.yml (fixed)":              "eAbyab8mzNKMnuYVh0Xx74cSSFbMvZ2SLpg84HEeyfs="
							}
							code: {
								constraints: "bUriOe5MQp4jsxRohK3jETCyY3KAZm1IVkNeP9tHK0E="
								definition:  "JKJXwsWevOKahYWxqFofIaL5Li+gf9gFJ5AT+J63IDU="
							}
							multi_step: {
								hash:       "BPRS4RE6AHP4IRFB9EEJNDME30HO007FQVH0US4AU2GFV6I7GTBG===="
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
