package site
{
	content: {
		docs: {
			howto: {
				"validate-json-using-cue": {
					page: {
						cache: {
							upload: {
								"x.json":       "MKIVoNS3QDV8Buw7YI6XwltgmNDghru1uQyks0UK73A="
								"x.cue":        "FJuXCe4slgv9SdzUU/LHP05GvuZmTszQMSYS4YZKto0="
								"x.json v2":    "LmhgPVe1uXi0TrFYxCUf5WwY8C6U5CzZmqNgdtgTcQc="
								"fixed x.json": "yUHUDUopn8P5BgOWXHrQX7c5KLdGrKnEh/1/OPzcb4w="
							}
							multi_step: {
								hash:       "M0C3LD24P1GM420QMUJC298KO6VMR9SE67O6KPEU24JC62U7RTPG===="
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
