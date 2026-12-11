package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-data-validation": {
					page: {
						cache: {
							upload: {
								"data: alex":                    "2xgYCiT6vF1LNluoXqcmaA5fjr7NfrqjkvfJRA7AAbE="
								"data: bryn (broken)":           "2gH03EOBH9CkMIwvut6T91oIGS44C8rLJUVaXB9Psr0="
								"data: charlie":                 "8K3cfc7f3eqSIIQuVFS9Yo4A4p+euvktKwzUibKZxjs="
								"schema: CUE":                   "i3GH+ZIyhMH8+1O9Et8Rq9F04X9UvKkp8zAAYTeZRZ0="
								"data: bryn (fixed)":            "IVC7ItHGhtxanWdZPA+mFz5VV0N0Xg4vKLujU0svEhQ="
								"data: alex (reminder)":         "u3OTz2OoTX0FW+J9dpDKfJxRYETq0r/NI6FeJ3YxzKM="
								"data: bryn (reminder)":         "fYZY2wvUGLt5ZHvoE+QnVKwnAsn54GMZDVO2RythzI0="
								"data: charlie (reminder)":      "KvlW8LXizw7VSuji5amdIRwCym03WIE/NNRBs3FsrjM="
								"schema: CUE (reminder)":        "bIkObkijjpgN3uxZPzoiReSK8b9qE4XCf9mHrJv8FU8="
								"policy: CUE (too restrictive)": "axPfw2m0pYk4V1eI+3oJV27q57LOALACbksULBf4mxU="
								"policy: CUE (correct)":         "M8+iN6EOgyapVjC5f3uupfCc8GYc7rQcwWuOvcuy7S4="
								"schema.proto":                  "+BtEnWbeOP+YRd0HUVTdtKJToFRVgZyfyc76Y/8yhd0="
								"schema.json":                   "KY5Wda5gdTlEZMbFkssoJQGBnI+037g4xP/kZDutQBY="
								"policy.cue":                    "3WIqeyy2vA6cJD8NhIy65QbcyL7uUJwqO9S3rwznUIA="
								"data.yml (broken)":             "DxaVe2iAbP8ucsXxkpk3awVGucWQIkItTg+kEZji/ZM="
								"data.yml (fixed)":              "r93vLAOqajcFu6TyEjEiE88Ssk6ZHOEKNrsw9entL3E="
							}
							code: {
								constraints: "4YLGtFiiqeWI1mqcY2gGHJOxP2DRHH8L8jGfuMntPRA="
								definition:  "s3aji1pt06vP+c3u3wUfeNl+AawBq3eTW4JHy8vVVWE="
							}
							multi_step: {
								hash:       "D18P7AL27JIU6N0SCAM1FU34NPH2VAKA1CBKG5PIKG1RILBA6MH0===="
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
