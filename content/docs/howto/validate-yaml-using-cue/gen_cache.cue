package site
{
	content: {
		docs: {
			howto: {
				"validate-yaml-using-cue": {
					page: {
						cache: {
							upload: {
								"initial x.yaml": "NGVOUfqTIHdtA/i3vRgvLLD7q6pn48bygb9u6mDC1Vc="
								"initial x.cue":  "VJu54198MAYLA4jJSCp8RBOZSAlvlwoRQeatZiL+U+A="
								"another person": "TwlHvqRz9qb2jWeJjEfyzZ5EBBzMeRdmqXMdPS1Cg7Y="
								"fixed yaml":     "xEjhyof3aCbaF71YAdI3ic6TKP52qfEsS9n+dJpT7As="
							}
							multi_step: {
								hash:       "RUSAFENBS7BR63ACH2RCI9IJLRHIKRE05NER1TQL7N7VHK4OCPJG===="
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
