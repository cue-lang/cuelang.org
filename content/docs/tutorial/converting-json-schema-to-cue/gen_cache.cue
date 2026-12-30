package site
{
	content: {
		docs: {
			tutorial: {
				"converting-json-schema-to-cue": {
					page: {
						cache: {
							upload: {
								"json schema":        "K5aTTtRMMR5fZSh0wQ1hyyeIXrk74ejWVeQKa2qaSfc="
								"schema.cue":         "j3N/6wA1K3L9TGtkwhmBBHaV9ge9mPCvMw/JHxgSZW8="
								"split_pea.yml":      "MKRTr97AsFTVMe6Fys196bt5/+BetH+J8Jlm55Jz4xg="
								"pomodoro.yml":       "yqa5C4qweHfmrBX7Rz8cZdp/p3aO75qMTpvcj344GHU="
								"pomodoro.yml fixed": "gvWiLiIRtRykKqL8O1Mu+5a2izBGy/C0MxjMgxQ5QIQ="
							}
							multi_step: {
								hash:       "5K2HDH5DB0DU1I9U8F20V9VUAI2LFBMI15LD7LRUA4SLBLT8PU2G===="
								scriptHash: "G1P78LAGG4P0LTVP123AUGTEBMR9LFCQE6P9P3HR8DBT7BUG71SG===="
								steps: [{
									doc:      "#ellipsis 1"
									cmd:      "cue version"
									exitCode: 0
									output: """
											cue version v0.17.0
											...

											"""
								}, {
									doc:      ""
									cmd:      "cue import -l '#restaurant:' -p cuisine schema.json"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue vet -c -d '#restaurant' schema.cue *.yml"
									exitCode: 1
									output: """
											tables.0.seats: invalid value 100 (out of bound <=10):
											    ./schema.cue:13:17
											    ./pomodoro.yml:4:12

											"""
								}, {
									doc:      ""
									cmd:      "cue vet -c -d '#restaurant' schema.cue *.yml"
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
