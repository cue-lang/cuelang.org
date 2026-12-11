package site
{
	content: {
		docs: {
			howto: {
				"validate-json-using-cue": {
					page: {
						cache: {
							upload: {
								"x.json":       "r9IBzlUqN4Tp6pvXgcHVdmGw+Jdbp7skRZJ5bjoTDh0="
								"x.cue":        "GNPZpPgxVlyXk8XkWoDn1ptvlAdI3W1uasBBZYipBeU="
								"x.json v2":    "gYVol9SbZtMNu/+A4lx+myyYWY8S2jzDn7un7Vmt7mo="
								"fixed x.json": "+wSN5DzuaophneFJwlAffKJXxv/CMgvf/mhDBDDQCr8="
							}
							multi_step: {
								hash:       "JBVITQF7A36SEBMJBFJ12DH8TIDEE7E85OKVU7EIA5OI45KEQ680===="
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
