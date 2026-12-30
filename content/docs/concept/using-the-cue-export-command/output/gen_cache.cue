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
									"default output":             "cbVmPpZCfNx+DslWTQq3loVXu0jk0o2UkIdajXUV7Vc="
									"stdout yaml":                "PkCgR2K/GpkFQi4MgY62L+JG6TLO2BNoPi4RyvvIenQ="
									"yaml:-":                     "8EykkekEKaA+HsdKTsMbldAabgr/NSDGRU+muMJV2Vw="
									"--out cue":                  "316XrbDPNP6yU0kJSL2KlR90TLdkOZ4sXvhrWFY+Coc="
									"--out cue no hidden fields": "0xFzBIQafaVFdGNgsusJeX6xOs8zpOhC+P/T6u1r7fQ="
									"--out cue --package foo":    "zUX4ZoLWwSWpRxXp1KXH4iNjxpZtFipPxgjwfHbCq0s="
									"--escape":                   "15II3OmrDEFtEAQrT62AFPg6HcWv1qktCeC5XWRZjmI="
								}
								upload: {
									"--outfile data.yml":            "1LKUyfDrkTMckwN0D27tgfN93WHOzQR08kH/Pqd+4fk="
									"--outfile data.txt":            "ytU5tk0BPIqDB0tqBYAd5aTngjVpD7ExQgKpAaZo6sQ="
									"--outfile datafile --out json": "4SptGdM6K4kqQkyXfX56xhU0vfZ9Tg6kjsmB/TyJTMg="
									"--outfile json:datafile":       "A53jFbG66xifrT5rM8AWXhQ9Kg7DcIFVqqZQI/AfRhQ="
								}
								multi_step: {
									hash:       "MR4HKHA0D9LJHQQCBTQ1RAK0DOMAA8UQ72Q8LLOU3HHF6C6C2G40===="
									scriptHash: "TVTCOHK1K6IF54PI4CB62FSIBJMCMB1BAOO6SNBVQ897AIDDN7UG===="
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
