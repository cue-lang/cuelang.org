package site
{
	content: {
		docs: {
			tutorial: {
				"converting-json-schema-to-cue": {
					page: {
						cache: {
							upload: {
								"json schema":        "Y23QxCJv2RY2+kiKBJxIFU1DfLVtrvQzjfjj3XqXz3o="
								"schema.cue":         "0q42h8JOJ/kBTtX1Ppt7lODkq/+BxnIWR9vqj4YFzgk="
								"split_pea.yml":      "7wYHyS4MJ6UpGmnIww+yv1TKBlGe08xqnYUVpNwtXCg="
								"pomodoro.yml":       "G8LhnTy3M9yp7tcHFzh3FzA6+rP5TFiUCNoyfi5/L1U="
								"pomodoro.yml fixed": "YfLD0l8MEH51Bs7SJ6x+DLiE9gTPdpzOQYHErG/vFlc="
							}
							multi_step: {
								hash:       "CF8MJUTP9I0PL7UE5U2P1BR1Q9ACDD79E1085H59RD8T5PO10LO0===="
								scriptHash: "G1P78LAGG4P0LTVP123AUGTEBMR9LFCQE6P9P3HR8DBT7BUG71SG===="
								steps: [{
									doc:      "#ellipsis 1"
									cmd:      "cue version"
									exitCode: 0
									output: """
											cue version v0.19.0-0.dev.0.20261201140553-807589727185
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
