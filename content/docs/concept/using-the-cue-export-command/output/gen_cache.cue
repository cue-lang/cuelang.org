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
									"default output":             "mng8DAET8RRAUh/KlO5r7MILpyN5wjpUn7KA0Rpcm3k="
									"stdout yaml":                "V7tMPYeA0ZMwpdgnEP2+aO7TbXAeQKbnvUBQi43lS4I="
									"yaml:-":                     "Wd01s4rCsUlbUh5aKvHqIiotkrR9wMbXQrHl04KK4bs="
									"--out cue":                  "pppVmYkogww4W1ifRWKElR6B9QWjgI++hhSN+oj3tm0="
									"--out cue no hidden fields": "WTHqp52HeoWLaQaK6CacEMm9mntT2t4WRxdLuijU0/4="
									"--out cue --package foo":    "nL/tTEZ33ttRAy0u6uoi1dxQUM6eYi7QVqfPuaJ/lDk="
									"--escape":                   "9ehmIaS+ntqyCMk2IsdbZPKwUDi1EbzgX3aBPtruKB4="
								}
								upload: {
									"--outfile data.yml":            "hqbu2lzxCajL2sz1dJ1R95WyYqDXK3mPNezEOIg/YZM="
									"--outfile data.txt":            "GFWTBsROpNQ70ksRhyECTeHjpvpG8UBsNU81EZbUvwk="
									"--outfile datafile --out json": "HuLZPJyog/VYrsPe0kpuF/p2hwyNRx6uoHv4YSXQq/I="
									"--outfile json:datafile":       "kuDWv5O4m3v7RXMKcrEsBCzfkjo3P+d0SGRD+1xQ2hc="
								}
								multi_step: {
									hash:       "EJOP4JHVT8BF1PK3Q916TT88JR4C7M1MC9RRM1SQDS444F7UL7V0===="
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
