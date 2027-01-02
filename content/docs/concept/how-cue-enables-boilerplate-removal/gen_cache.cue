package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-boilerplate-removal": {
					page: {
						cache: {
							code: {
								"intro: references": "/bhIrY37tDc41VWkVb46dCmpP0TNhr2iSMzvBduzQ3c="
							}
							upload: {
								"baseline input":   "8vGeKFM8TnSxg1b+FOSoh6SdGzPyFMAVCO0JzeXN1v8="
								"baseline output":  "wuEkCpIrFleuuU7mSUgRlfE5ViFpKWOm5L7aq7QJHmg="
								schema:             "/0vRv8qum+HmK6TsLQv4RvHlo6rR9QAjurufP3kAaVw="
								"schema reupload":  "VCgSQfsi3HkF/fIPrGA6lRyvq0lZoG4uML9N4cHxbrE="
								"schema output":    "f9vQa9vnJ2pCCzCusy5RiNQ7UYYGyWg/02+dzvqySEY="
								defaults:           "PIj2DS9ZYXTP0Q50HU2xrpzKg9ofqLnoIXjeH4KtCYA="
								"defaults output":  "nPR4nE6YWHNJq0rNnpe8NR5ZOCXv6ZReqX4qHWnM20Q="
								name:               "VzeNnupocMKFiyMdAkUQte47SH0C53Y0OfTSnuPWVRo="
								"name output":      "UM4uAeELC5MZb9vvw77yUegGto98ImlAOaDgxpEwgKs="
								"extra app":        "LnI39gDu67UPygiO1SMc5Tl+Kbxweb1OLm/yA9HLTeo="
								"extra app output": "7ZI6m/+lzxQBz/L74jUx6ySIAumldSrv5Mz3BOkw+C4="
								"pre-trim source":  "hp8IjocN1woUrjZEHpetMtVVjMPHPR6gss2H27dhMYk="
								"post-trim alpha":  "60UiK4XQrKEoKD7j0qg1hPALGjq1bZcbByEkeJytbxU="
								"post-trim beta":   "SvQ2vSZp5W8buRcsbDEvialltY5pdLDU8BzKziN+NZk="
								"post-trim gamma":  "N8cpvUUHiVP7BYrvgxzkrit4n9BC+L69niyFL6RjNSA="
								"post-trim output": "JfauY4rRkg80rnXqKgcE9DdiWCKAZanGOVZQk9WFETE="
							}
							multi_step: {
								hash:       "IKRALFK1PCG9LQNE4D0CSJNI2IQCAOKT36UVM5SS7DML1FMACB50===="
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
