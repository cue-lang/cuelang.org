package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-data-validation": {
					page: {
						cache: {
							upload: {
								"data: alex":                    "ycbb32anorZzlbTXoiCeZyvqqm0nai1rpaOEMvbyZB8="
								"data: bryn (broken)":           "TjzMB1ls8mrztA0Ki4A1HPTPk97jXMN+lutyeZtW4p8="
								"data: charlie":                 "HpXZEesHK7Bhx6CNAI0wGh1nEYyQapj71qPIlqXeHno="
								"schema: CUE":                   "O/dT/tjdJyP4t0CF0104KkTa9ecBhSClOtSpecKshzQ="
								"data: bryn (fixed)":            "7tWM8AznFwmwHcqMbj1UYT/PtgvzA84B6lwrPdc78Q4="
								"data: alex (reminder)":         "RxnpE3oFQzZ3J7ROfKOnL76hReD+bnRmgvAMa6co3f8="
								"data: bryn (reminder)":         "8fcSli+IRBdE8OVziZ5wZTnizuKim89bYOR9cZaTMVA="
								"data: charlie (reminder)":      "ETXPMg90bVzBiCfpzW0XF/lM6+BFRVAI7M6Rm8I+HRM="
								"schema: CUE (reminder)":        "SnJugGXQNC5nfs5VbO41m0ACcoGmK78g6hFEhJaMW3Y="
								"policy: CUE (too restrictive)": "Amre8pSZKFs9Zj7iSrsXzDWCpTRYSmqPWxRVhfK63AQ="
								"policy: CUE (correct)":         "v84NJwS2vdqVRlqH8mgjygdb9IcX3JcVyQVffoz/KL0="
								"schema.proto":                  "cq0Bp+EeWnlbuz95x9FMXNmVLhDValOssAd1iWjgoEA="
								"schema.json":                   "OZNAoKXNDddQ9LvYmR3Rf571Kp2Q+q/qymSv0XBDgIg="
								"policy.cue":                    "i0J4ATIz8twolbAMenKoF8hEmoqrFV0qSi8OdkeyCX0="
								"data.yml (broken)":             "WQMzX1Fk5xINZ3+FtntcTEggzP7SSi+Y288AuhSvjaY="
								"data.yml (fixed)":              "d4IFZfaHeLkDOrPIfY0GWEwgpu1k1BJ3kePBZvaaEWs="
							}
							code: {
								constraints: "0aGDS45wSw6/afbsFNkdBbIbkUtbIGsf70fOMOqUIxc="
								definition:  "z23Y42UKF5oujpqVh3aDmZqQuqlyHJY4ppDhzg/vzOo="
							}
							multi_step: {
								hash:       "KQRCDI6S4MMQ9E1SKTD45BLCONP9JO39G7VM3V98R2MVFD3K5400===="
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
