package site
{
	content: {
		examples: {
			cue: {
				preprocessor: {
					page: {
						cache: {
							upload: {
								"upload initial files":   "7vbB2a93xIrtU3ARZ2LsE9X1rSNu6nMOVY1x9j0nMN8="
								"upload additional file": "di5PY76xbgqTLl85Yx+xgkmv06Evvnf62hmZlYvht/Y="
								"a hidden file":          "pw+KQRG/kLtLyJwTKFW5wDTWpYg0ccRryGuSE7V6jTc="
							}
							code: {
								"a code example": "axM9hF2+8Er3D5gaBa+8lwEaioIDYhD5fRGmHTMOxLM="
							}
							multi_step: {
								hash:       "S3R5RQV965SAKRD8GBQM139730C8ULJIK1GQEMT8KEK6COTG0IB0===="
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
