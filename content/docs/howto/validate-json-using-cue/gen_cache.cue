package site
{
	content: {
		docs: {
			howto: {
				"validate-json-using-cue": {
					page: {
						cache: {
							upload: {
								"x.json":       "BOpXziFk5qH1K2Hy5P6SZH6Ff2z12LWy1LCRE/EH9wA="
								"x.cue":        "zVYR1Nowu0yV82Ocx86+pcxIvHREnr3YjUW+jb7M1i4="
								"x.json v2":    "IQeXdKlPvYDjpOv6rN4giiRodT+pCn8V/ZXSoWOOzB8="
								"fixed x.json": "XIsWCMLrjOvotxbLvJr+X1KMjmSerO0eeziWrlrxNwk="
							}
							multi_step: {
								hash:       "0JMJKD17KJJMU3JJ5E54U6RL2VGKLQ7L2PCNIAO84CEDH7O1DNG0===="
								scriptHash: "U165M0FDB210K43KGC992DB07G23RP7ULJKBO7O7UJ28GPM1DEFG===="
								steps: [{
									doc:      ""
									cmd:      "cue vet -c x.cue x.json"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue vet -c x.cue x.json"
									exitCode: 1
									output: """
											people.Rob.age: conflicting values 42.2 and int (mismatched types float and int):
											    ./x.cue:3:11
											    ./x.cue:7:21
											    ./x.json:15:20

											"""
								}, {
									doc:      ""
									cmd:      "cue vet -c x.cue x.json"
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
