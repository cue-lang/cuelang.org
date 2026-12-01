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
									"default output":             "x5deiyivDjEv3Wu2fiUrSrWamVQzUr4rG+x1uRA7kZk="
									"stdout yaml":                "aey6BS5mQFIr2mK35MlM2UFgHl7fyVKJ8Ba8Tl0+L1s="
									"yaml:-":                     "jG0Nj84EStw/g63NmCn51z+shNUXju1Di+3PgoMRRws="
									"--out cue":                  "d6i77iS2X/XGeFOEEdhcUuzfT+DacI7gwXn9x8MFnjg="
									"--out cue no hidden fields": "CCgNU8vtMj9/eiX0zrla9/37sk5Zfu1S/3HcbqVLNs8="
									"--out cue --package foo":    "tipGZHGI4KmFDKqV3EyVQ58PdXc1OqTx9NJLwzUW8qQ="
									"--escape":                   "mI6DffJMwRQ977PPOGFeYP7iwxndq82Uug48Taz1hEI="
								}
								upload: {
									"--outfile data.yml":            "w1J9NEt0K8CQiVeyp407RP0zEwC4Cor5Qpxo9eRd4IE="
									"--outfile data.txt":            "7L1CWx8Vm+yoIyXJllgXKgiH3aJ+ALCLuKaMZjALpGY="
									"--outfile datafile --out json": "7eQgYVfr1I3Bsix66/3uuNGYBerbdBOy61Y3mw4sj90="
									"--outfile json:datafile":       "UVCo5bYYiXChD8OZXxBKialkGF3fPFJTNLU7V/rvs4c="
								}
								multi_step: {
									hash:       "HBQJ02QR21DTLLLKD9IOOMHLSUE8FUAQVMM2H8A04MC0IVEPR8DG===="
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
