package site
{
	content: {
		docs: {
			howto: {
				"validate-json-using-cue": {
					page: {
						cache: {
							upload: {
								"x.json":       "0+2NHmYqV3jRjV8PFurcXKhumut3O8ywVoNYX3YWZl4="
								"x.cue":        "5wZQSZABDTeyybA5BkSYSPHOXzVej4G287hZiiNB4cw="
								"x.json v2":    "q8JKj7xToCoLr7CpP+jS8+e87qB0Ophyuyg66QAfOZY="
								"fixed x.json": "Z/mQ9S/sFdF5Zf5COLAJwQpOSpr8WQiYuTrkT89LNwQ="
							}
							multi_step: {
								hash:       "AJLU7M38V8EBK7DG3GT842CHF7S7T1LFGQKT45OPAMS6H6OSHQ80===="
								scriptHash: "AAA3CVDQRKSCMFV7CUP90CM199MG6USVJE9DE2KGITAA48SRPHGG===="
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
											    ./x.cue:7:25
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
