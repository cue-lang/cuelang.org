package site
{
	content: {
		docs: {
			tutorial: {
				"converting-json-schema-to-cue": {
					page: {
						cache: {
							upload: {
								"json schema":        "HkTMcOybxgeQVT78FXxerk0gEyn/1Zj8kvcC/enhYrM="
								"schema.cue":         "rXJ95ksFw26Vch29AKFnl7gAL83Z3/qTZ3t8RCJ7AjA="
								"split_pea.yml":      "VmwcJB2x4cFOC5XmJBtYsqXABohsynIw/kkaYx5W1dk="
								"pomodoro.yml":       "C81TajpVhPf8ap7mJgqQM3LLrZtlhHn6ZqNYE96MYc8="
								"pomodoro.yml fixed": "rQ7f7r9GphHJEoavhkmM3ny+uK6lRZ/5EfQDe0HQIUs="
							}
							multi_step: {
								hash:       "EGP5T9BAPQRQ0LD8QQ0L2I3H337JK79GQ7EL20FL93QPFN6P24IG===="
								scriptHash: "G1P78LAGG4P0LTVP123AUGTEBMR9LFCQE6P9P3HR8DBT7BUG71SG===="
								steps: [{
									doc:      "#ellipsis 1"
									cmd:      "cue version"
									exitCode: 0
									output: """
											cue version v0.19.0-0.dev.0.20261225232148-95018159ac01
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
