package site
{
	content: {
		docs: {
			tutorial: {
				"converting-json-schema-to-cue": {
					page: {
						cache: {
							upload: {
								"json schema":        "HH2v49N183Grg2WeUkRoCpX7KGV264yj2Dkk/NvRuRs="
								"schema.cue":         "SDZMX0R5oUfNW7LTZtgSO/moXGcbizdbfAbfikhMppA="
								"split_pea.yml":      "rQyvUsoPT1cvLmqctfzSKto0+KUJz7+s+Rh7SY+vaX4="
								"pomodoro.yml":       "uRKhDlK+7zsC1Tbfb8uvqYKYr70LEn1UTgZMkUF/aHk="
								"pomodoro.yml fixed": "iN89LHNjBgVIcbX4AmckMuFnSblSX5JAtJtZUFoDcwc="
							}
							multi_step: {
								hash:       "19BDF2UT69HB4TNJBS78L24KL4P0P14D749LKGMB8H3KLT4PKT70===="
								scriptHash: "G1P78LAGG4P0LTVP123AUGTEBMR9LFCQE6P9P3HR8DBT7BUG71SG===="
								steps: [{
									doc:      "#ellipsis 1"
									cmd:      "cue version"
									exitCode: 0
									output: """
											cue version v0.19.0-0.dev.0.20261231170329-e9dfd72e6650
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
