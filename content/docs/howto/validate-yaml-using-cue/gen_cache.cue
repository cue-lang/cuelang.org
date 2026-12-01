package site
{
	content: {
		docs: {
			howto: {
				"validate-yaml-using-cue": {
					page: {
						cache: {
							upload: {
								"initial x.yaml": "UBcx40HYABYhl94Kzy3hF4OAZ02GJnK30KAlyGLGBmg="
								"initial x.cue":  "cxvl5fu83Ryk8hd81SeMQo9iEcGjDehEMpSwKk7DdpQ="
								"another person": "sIFgc9Y89xWePC8JUllNPo9Id2hPMCl/fLjuZdiLIAU="
								"fixed yaml":     "QFjs5r+7eTCAMQITocz2YJCUICVLZf4MWFRB+Xkgvjw="
							}
							multi_step: {
								hash:       "9CMTDB952EE79BI4M6BU55QSFOVFSJF94ES7MH4SQ8SQ8583SOC0===="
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
