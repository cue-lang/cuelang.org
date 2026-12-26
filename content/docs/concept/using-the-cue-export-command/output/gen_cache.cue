package site
{
	content: {
		docs: {
			concept: {
				"using-the-cue-export-command": {
					output: {
						page: {
							cache: {
								code: {
									"default output":             "jzat9z0x2B1FZvECFNe03e2OUIU0lh61MByEI3r6bCc="
									"stdout yaml":                "RNhX0ySjcoATDHsPXGRgsMJiFXM+rPhoiVZZCWuKv4c="
									"yaml:-":                     "LKr1EioKJCRVFu9PUvqq3B3HvT0oYMbgvtwYreznGdU="
									"--out cue":                  "ADixkJ6ZWYg+Y77pRtDDSvb8FtocM03RW88Sas1seCM="
									"--out cue no hidden fields": "GazCrjnK/8zypQq5OMqm1+NeBPOgeWsuigycytCW+rY="
									"--out cue --package foo":    "40b6JRMOOxPKMmw0SKHWB4de5HTamne1+eVO5iqdCrg="
									"--escape":                   "igFeIyceF6EarN97UY5mhmHLe2iOv08R/oF8i9wkar0="
								}
								upload: {
									"--outfile data.yml":            "+ilvC7tI5omY4PGVoNwi3u9eu3iuFkQ1yCSjrdmIgdQ="
									"--outfile data.txt":            "Z5qN6Ne7qLiw5WN7cT7MqFpU5r3qbv/gm1Sj6DgQSvg="
									"--outfile datafile --out json": "wfAWIcaIdKHzGoX71Z+Cg5wyMO2quDoA+TU6xcmmPlg="
									"--outfile json:datafile":       "jJV75xgaPN7uOV2/dy45dKiiVNPJo4xdB5Sl2vLoD5s="
								}
								multi_step: {
									hash:       "RA7DHN26N8NVNQOAI4FSGPOKPTRCRHBP937QP1NJ1KRN0QK1QHO0===="
									scriptHash: "L3L2DKT4LCBOMUFUINT11UNJ16TU1DRUIO6VISUNUVFMT2O7KFM0===="
									steps: [{
										doc:      ""
										cmd:      "cue export --outfile data.yml"
										exitCode: 0
										output:   ""
									}, {
										doc:      ""
										cmd:      "cat data.yml"
										exitCode: 0
										output: """
												data:
												  value: A string
												  list:
												    - 1
												    - 2

												"""
									}, {
										doc:      ""
										cmd:      "rm 1.cue data.yml"
										exitCode: 0
										output:   ""
									}, {
										doc:      ""
										cmd:      "cue export --outfile data.txt -e data.value"
										exitCode: 0
										output:   ""
									}, {
										doc:      ""
										cmd:      "cat data.txt"
										exitCode: 0
										output: """
												A string

												"""
									}, {
										doc:      ""
										cmd:      "rm 1.cue data.txt"
										exitCode: 0
										output:   ""
									}, {
										doc:      ""
										cmd:      "cue export --outfile datafile --out json"
										exitCode: 0
										output:   ""
									}, {
										doc:      ""
										cmd:      "cat datafile"
										exitCode: 0
										output: """
												{
												    "data": {
												        "value": "A string",
												        "list": [
												            1,
												            2
												        ]
												    }
												}

												"""
									}, {
										doc:      ""
										cmd:      "rm 1.cue datafile"
										exitCode: 0
										output:   ""
									}, {
										doc:      ""
										cmd:      "cue export --outfile json:datafile"
										exitCode: 0
										output:   ""
									}, {
										doc:      ""
										cmd:      "cat datafile"
										exitCode: 0
										output: """
												{
												    "data": {
												        "value": "A string",
												        "list": [
												            1,
												            2
												        ]
												    }
												}

												"""
									}, {
										doc:      ""
										cmd:      "rm 1.cue datafile"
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
}
