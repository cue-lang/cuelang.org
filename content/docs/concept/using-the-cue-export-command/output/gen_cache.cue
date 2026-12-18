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
									"default output":             "xvxBtEx64SBGWsktGpKAY/0NPz0lyVCvcayox7rIIkg="
									"stdout yaml":                "KisaZ3fenMmpLmzjK9b/tuuh2686pnrQ/gUVUjRqo+8="
									"yaml:-":                     "Pa3GQ2OmVzPKzdPVtq1iP/oV6yr7N2uDZFEBQBoE1As="
									"--out cue":                  "Zm8rAcuc6H/2D3LyW3Z5oz246/IOUlZ2ZbnnV8ZQBPg="
									"--out cue no hidden fields": "bY6e1lbshUSTuIGv3YcMlKKFtl6QwkFNBGJ+rdoOAbk="
									"--out cue --package foo":    "PJml3+nWgPEwASQuHPTj4a4HfOGtOdT/XUy8okmWhHE="
									"--escape":                   "lbWKUPe4KxJIyCcNtnfMk6SIn9Z1Izg9AxTXWlUYZrA="
								}
								upload: {
									"--outfile data.yml":            "bmd/m9QbTQrG6nhZOgmcK9obS5nl6YJ0wUvQfX/yIGo="
									"--outfile data.txt":            "YmBldWx6sl51ChconRhpgrkHfAMerVHY1uli7Q1qtN0="
									"--outfile datafile --out json": "sM/YDRCtywnaoGlAr6jZGg4n3B1o8dNc8if+665arng="
									"--outfile json:datafile":       "ptIGI1RXjjt5XLXHIs3/L26A2zwgV4lqlxpb73Gjaoc="
								}
								multi_step: {
									hash:       "GA6NPGI8ROUKUHBFNH90L3LVMPALHCU9QA5BRR7IAB2NO1QQQ71G===="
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
