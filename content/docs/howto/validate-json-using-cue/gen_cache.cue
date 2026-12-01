package site
{
	content: {
		docs: {
			howto: {
				"validate-json-using-cue": {
					page: {
						cache: {
							upload: {
								"x.json":       "WKHL3alAkLQw4RU88+T/uFGvIaNk3R8hMHAM4bXSfpw="
								"x.cue":        "LXaQfuAJYPR/SDHUvLieP0fYlZJL+QX/Xj59SWYreV8="
								"x.json v2":    "cVrztGgmEli/uOAI+Lc6Z6p3fu1jCjQuDqP0SZnzWpE="
								"fixed x.json": "EDAtHQU0ECxYsYI3o4uVA4aNiG4M5QPtnxRdirOH9qM="
							}
							multi_step: {
								hash:       "IC5F6MVLSJ9VJ19CEQBUJF9B9VACGH44DN8FU0QD2MTIGE0DL07G===="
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
