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
									"default output":             "Ke4TWVy0IeQ1MlJnFFbG09UmzNm9INKZ2/213Z76dG8="
									"stdout yaml":                "RdKfVDrt2WTkucVE8l4WC8Hphdwb5taxIzMVts9H9yU="
									"yaml:-":                     "dXz8A/aa5/O4t1Iw5fOH8zYomZB23XTtR1Oa37ymraU="
									"--out cue":                  "fAY0niEyiZICCQW6YiK8pCYty6o4smssyfPOcrFtJJU="
									"--out cue no hidden fields": "plQ+/cthb120b1MlT0Snzi8twYIejhsu5rwb/t1UAQ0="
									"--out cue --package foo":    "vKsjpUfTN/kLahLalJCEwFqEos5NKH+FqyVJmd++3y4="
									"--escape":                   "pLXdYOXZ+3bFjCra1kFDUgVVZkgBiSZN/q/dSMsYmsU="
								}
								upload: {
									"--outfile data.yml":            "S3qxYirFpdnCjJpc1QCGSwu/WgqzzJ6a5FizTqe2224="
									"--outfile data.txt":            "M5DuurezZ0TjxMBSrrkbgRP32tPjz9mEnCpTeWHW6X0="
									"--outfile datafile --out json": "ikfr1ojkHvPngDwn4kNFIVX+rBCOB/yrOffaxMSPuKw="
									"--outfile json:datafile":       "ChZjKwxVuoK07/FpHFGcCiVHAxmDRHb1v00blnar16I="
								}
								multi_step: {
									hash:       "JPNI346SB7V7LPN1OICGLFLKO68HNM124AV9NQBAU7KI1DPLGOP0===="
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
