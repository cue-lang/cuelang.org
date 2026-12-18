package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-data-validation": {
					page: {
						cache: {
							upload: {
								"data: alex":                    "cRRO2LkhGZpW6pZKoXUw8H251eQjS3UqGakTbxyrS0A="
								"data: bryn (broken)":           "P5PROgMotEd+WTYH6eFs2TEGqpod0CodFftnlc2KENA="
								"data: charlie":                 "lUddFAOrRD7Af+ib8vZkOsx1DXa5iP0tWGwinrE8Ez0="
								"schema: CUE":                   "u3KKEM1m4fYcDV708NI+LxwdpAtsXJs+dBl2hPpGQvg="
								"data: bryn (fixed)":            "91ULDczWsrlSLOlpwDT8IUtOD/MaQwPVgi7dDbYhSoc="
								"data: alex (reminder)":         "M9sQhYd3eJ5u+jNl7PuTCpvBnn7gFtaLRwqN6OjysFQ="
								"data: bryn (reminder)":         "5/fVzIXN7REBj8KqVuDdobYG4fnIbURRhpec3hgAcVk="
								"data: charlie (reminder)":      "LEZgjmrGYxjcr9eKvCKyujqnKajBjweAhNaK+bqvqLM="
								"schema: CUE (reminder)":        "2Tu5Ek+mKBvVGLlGgpHZ94AXatkFd8kbqFglJedMkp4="
								"policy: CUE (too restrictive)": "HPJA/FTSWUOIQFL8pOVHabGg38jY6fkUiQmo99kqwho="
								"policy: CUE (correct)":         "MUdsrTqGprNOYfpPtncC8O4sODFg8erfRSoNtPTrcTE="
								"schema.proto":                  "z9VtPANw8PJ9+oPTpR3/wL4vIXFAyhROJmx7jiAtRCs="
								"schema.json":                   "GNqFI6uNZSWJ4K+n/Qopk8Nu+8bNtFvrznJHfcqqgbU="
								"policy.cue":                    "cn/U6Z9bBww74L55CzzGBXZSlZv1m3Cn7mMU7ia/8l0="
								"data.yml (broken)":             "czWmn8O3jb1AkliyN1PrI2PIBNUou35EAHyx6UtXHFo="
								"data.yml (fixed)":              "01cgidrbMbNE2aWHddlw50H/01dIj9D/qZcJW2z/2iE="
							}
							code: {
								constraints: "6Cp9SFi5ZzofZk9Uj8d0Z/m+f5j6uihEE+1IwioTVko="
								definition:  "c1ol0a5E4YPsHqm2wetulMa7kzqBQd+MgrsiD00EmJY="
							}
							multi_step: {
								hash:       "7BKJE38G77TMLL6MKC46DCDJ45N836LECRTUBS62IQ3F0DFNUOF0===="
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
