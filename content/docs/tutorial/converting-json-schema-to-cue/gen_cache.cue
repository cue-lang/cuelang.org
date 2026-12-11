package site
{
	content: {
		docs: {
			tutorial: {
				"converting-json-schema-to-cue": {
					page: {
						cache: {
							upload: {
								"json schema":        "3ziZy5TkTmCwj0pi8HKCTPY8TEgxpLaAyjgleYuCQ3U="
								"schema.cue":         "JaVJ88Oy1FPQwiEpJResGNbKY/gEMse+clFh9KQCTug="
								"split_pea.yml":      "rNrf0gg3KGPd3n7zcBVzoRzMmCtACY9yUWT7VpCX0EA="
								"pomodoro.yml":       "p7VDzpW1c2RBcV9cPioQ/T7NTbxEz0xNYa0DITeWJYE="
								"pomodoro.yml fixed": "30iEKyDv0ERkbex+kd8ixXs2/Q8X5g58K9dcvec0SVg="
							}
							multi_step: {
								hash:       "P9AHDB3S4UI5VO3A6JHMLI14GL7VUK3TRKI7OK3RFCEFAU8CRT80===="
								scriptHash: "G1P78LAGG4P0LTVP123AUGTEBMR9LFCQE6P9P3HR8DBT7BUG71SG===="
								steps: [{
									doc:      "#ellipsis 1"
									cmd:      "cue version"
									exitCode: 0
									output: """
											cue version v0.19.0-0.dev.0.20261211115340-007e51529974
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
