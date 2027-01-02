package site
{
	content: {
		examples: {
			cue: {
				preprocessor: {
					page: {
						cache: {
							upload: {
								"upload initial files":   "U7jybl7CBnbQLrhCHGHJfI0GKlLrCIgtvKmXmumf814="
								"upload additional file": "LcDXE8DabJISdNns94TTjZMfDWLqEbhpxUUpSmaa6oI="
								"a hidden file":          "VGaOn0wXZx44u5Cf83B9+qATp71fAQJA/S5iet7TPPM="
							}
							code: {
								"a code example": "lW0qkzxXRB3oZdhahPCo5tK6W+GsJKv7vSzWxFZyWEE="
							}
							multi_step: {
								hash:       "3687EM8B8L58O9MAIP15L68DDFQLE2108GS5D2G5HRVSBAG3V5HG===="
								scriptHash: "1K5IR4L5KQL27R6E7ANJ8AGBNEVTHEJKDL4DS7JRTOBCVG32LFNG===="
								steps: [{
									doc:      ""
									cmd:      "cue eval"
									exitCode: 0
									output: """
											x: 1
											y: 2

											"""
								}, {
									doc:      ""
									cmd:      "cue eval >result.txt"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cat *.txt"
									exitCode: 0
									output: """
											x: 1
											y: 2
											z: 3

											"""
								}, {
									doc:      ""
									cmd:      "grep bar foo.txt"
									exitCode: 0
									output: """
											bar

											"""
								}]
							}
						}
					}
				}
			}
		}
	}
}
