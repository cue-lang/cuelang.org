package site
{
	content: {
		docs: {
			tutorial: {
				"converting-json-schema-to-cue": {
					page: {
						cache: {
							upload: {
								"json schema":        "yhUaDvCp7++zpaJ4blGNPLgRQTbtgaZxsRjc6tF7/P4="
								"schema.cue":         "9UZ0rb7goospbb8RHAoE5KOBq/t3nN/OYB7DL2wgOzU="
								"split_pea.yml":      "c/p4aqImN9i8BO+aUP0jZJXHYtamoT8tkAu/rDP4rDY="
								"pomodoro.yml":       "ZLq2btgfD7RXMIgXF99y/erL9cfSEW+0JPT9W0kVSfs="
								"pomodoro.yml fixed": "Pkw+LdziAMYpWn9OHJzfzEEWGK3I7Pj1MvdN3AHHo40="
							}
							multi_step: {
								hash:       "FGV4NKA81C3MBD4T04GFHSQ6SKPUQ4NHKSHSKQS3OUSUBNFBRT7G===="
								scriptHash: "G1P78LAGG4P0LTVP123AUGTEBMR9LFCQE6P9P3HR8DBT7BUG71SG===="
								steps: [{
									doc:      "#ellipsis 1"
									cmd:      "cue version"
									exitCode: 0
									output: """
											cue version v0.19.0-0.dev.0.20261217235355-c6a22c6c282d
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
