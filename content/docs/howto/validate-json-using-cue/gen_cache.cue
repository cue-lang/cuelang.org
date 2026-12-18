package site
{
	content: {
		docs: {
			howto: {
				"validate-json-using-cue": {
					page: {
						cache: {
							upload: {
								"x.json":       "vKNxCGKlw+78oBPsj0pcF6fEBBW7FCkGqmF4O7t5+hM="
								"x.cue":        "2ZxFpdbDJxzJKNXLiYXwT0BGfqRQqp+Z77Y//dzCocE="
								"x.json v2":    "Hk6fGy91mZSo83obeIKSCnvP4mdQTno42VRNssuqKms="
								"fixed x.json": "a9n0vfb52irmVdj+XivDWqhpmcwMzCTuRi1+tsKjK58="
							}
							multi_step: {
								hash:       "M8NA3OSC8B4IM5MCTC2VI1LK20KQ4VVOD476ISGFEJA4DF731V7G===="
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
