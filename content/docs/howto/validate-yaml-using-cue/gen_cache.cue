package site
{
	content: {
		docs: {
			howto: {
				"validate-yaml-using-cue": {
					page: {
						cache: {
							upload: {
								"initial x.yaml": "ap1h7pRifTI4DU6qPeUASpWkSVPifAGpiEa4fAPtswk="
								"initial x.cue":  "8iK6se+CQ3mGiRNWwf05cy3Ivxgfv5zlUDsQgEDv5wo="
								"another person": "/mztAdMyRKGVLDpJkse4TmNIlSPgnOIk/Xuw5FMgIzE="
								"fixed yaml":     "vTno9O8rFM8+c7BX06Vg0sidC6o8C8cwT5G0UJEHdz0="
							}
							multi_step: {
								hash:       "EEBVK76TEKT0D2AJRGJFRMSSQ3P7NSQKJ7EHPPG04HLGAPHIIONG===="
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
