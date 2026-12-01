package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-boilerplate-removal": {
					page: {
						cache: {
							code: {
								"intro: references": "H1PatmWtyMy3GwOQWdaAki92T/5szNG6ajVjsQGxSOQ="
							}
							upload: {
								"baseline input":   "8mAJLw6pKEDIJZWA08YiE/R11qpUyb6KtqPcz+uwycs="
								"baseline output":  "tdinB1U7qFd91KNhiORY1UISFltSJbNDq8itEDRouH8="
								schema:             "sRdyJQ+/r7bA73PgwdTZGY1ex0buueqSjpaHmUdDHX8="
								"schema reupload":  "M1qF74Cb15tIRRHG8cagdJSL8G9YfO7Ds1KEhO2iLX0="
								"schema output":    "J4YgX5K0azgv7AIt2bfBKB8O/rWa12q4WJouF/puY08="
								defaults:           "VVONjro1Pms8MijZPiNzHJahkaAdrol/8T2Q6L9598w="
								"defaults output":  "YvTdhKPG4nfd7+U44nLWYImVqsJDqlcfRz3D5VNF7lE="
								name:               "WgaQ+FHOxYXGVr998vSbBBTFVqFv3rRJVRbAvNtYn+A="
								"name output":      "8wCKNi8lz8fTgKwMO4KdpJPixbPxKgVAtBa9/9G2ISw="
								"extra app":        "T197RKCtdKfANgmAGfsIeWRO6b/wyDz6zzuaUXhOWbA="
								"extra app output": "Ar6f72lbCcnILc1pkrCpn6UpdMxsjPrbV1WlmPpmajs="
								"pre-trim source":  "V5un1XYbRzb3WdbLkM5gXarBLBf8r+NmSWIz6QJMBvY="
								"post-trim alpha":  "Fm7Yw1I1DlPmzbpEVBLkS0YAlG/bujI7Nx2gDNT9yg4="
								"post-trim beta":   "oGet6IqQVr7tPqGJBk1zQdgUDPaV+J2tjRR6rfF80H4="
								"post-trim gamma":  "YsYiQCDbFeaiILbR2/wWLj+4FA0AI+xudv1AHfWQ45A="
								"post-trim output": "rL3ItvRQ8QmZLhrugT+trN958GquyexxF+ERGtFLe0I="
							}
							multi_step: {
								hash:       "RI2RF342QKPCFO68AFA38KAJ3DARVSF4N440R6JI37QB2F4FF9E0===="
								scriptHash: "JIPADP79TIMUIMVVO8STGAUSB5BK8PD9HO8VR1AGQAL09MO36AU0===="
								steps: [{
									doc:      ""
									cmd:      "cue export -o configuration.yml"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 1
									output: """
											app.alpha.port: conflicting values "8080" and int (mismatched types string and int):
											    ./a.cue:3:13
											    ./a.cue:6:12
											    ./schema.cue:6:13

											"""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue trim"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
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
