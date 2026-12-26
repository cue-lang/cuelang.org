package site
{
	content: {
		examples: {
			cue: {
				preprocessor: {
					page: {
						cache: {
							upload: {
								"upload initial files":   "GNOmnvClGwuHHWmfm44kXg7VE7sOJKFGLIiUZNlWoO0="
								"upload additional file": "b2XEq5EZp67fkkQUcAS19K37lPfSKCKBorEhKPDxJAY="
								"a hidden file":          "lxH+beN7JXDWq1t9d/CBa0E0cabw7D6yTG0VUxMwKCw="
							}
							code: {
								"a code example": "7d34RteiWrQERyiWqW6U8H19qfKlcmwMwY4/fTlfGjE="
							}
							multi_step: {
								hash:       "67933OK6EKQEDF2BTPK89SOBV36O6TQHAFFQC80416OKISIVJ980===="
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
