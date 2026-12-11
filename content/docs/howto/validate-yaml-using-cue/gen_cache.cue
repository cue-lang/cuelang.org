package site
{
	content: {
		docs: {
			howto: {
				"validate-yaml-using-cue": {
					page: {
						cache: {
							upload: {
								"initial x.yaml": "RW0vQY1yC4NOVEj2omot48/tSOIsHX/I+XxOl2+q8Wk="
								"initial x.cue":  "l09FwGhUz6X7FDc8VEtx2Tohj4NFO//EY77DEBZD3nk="
								"another person": "6dhuwHX843fCnuX70C5XTWHV8vegw2tjoIisSC1iqMU="
								"fixed yaml":     "aR4S0J/i9S3Ih4RF1yk0B3t1bBKIlA0yVR3Rfxk/3p0="
							}
							multi_step: {
								hash:       "SPND6HMQUMOGNUN8VFKGJM1N2CR182RHJD0HPOG32BSHICJTOQLG===="
								scriptHash: "FCVR3RQM9KMC4K4253KBPI107J84GMJJJ8ULKG41E4AVUBFH6UUG===="
								steps: [{
									doc:      ""
									cmd:      "cue vet -c x.cue x.yaml"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue vet -c x.cue x.yaml"
									exitCode: 1
									output: """
											people.Rob.age: conflicting values 42.2 and int (mismatched types float and int):
											    ./x.cue:3:11
											    ./x.cue:7:25
											    ./x.yaml:12:10

											"""
								}, {
									doc:      ""
									cmd:      "cue vet -c x.cue x.yaml"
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
