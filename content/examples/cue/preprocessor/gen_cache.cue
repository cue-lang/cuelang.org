package site
{
	content: {
		examples: {
			cue: {
				preprocessor: {
					page: {
						cache: {
							upload: {
								"upload initial files":   "THvzL4EeagV7RXz7S8UnNZzZs4VRuq8bZkDoJp8aUvo="
								"upload additional file": "8JzGywt67z5HL4dSGuJDKff7xda0oMYZ+DG2ZQbKdgA="
								"a hidden file":          "kCKZ8MVoGB8eGyJeJ0un5KytTTsnjxcHiqEPWVPfuAM="
							}
							code: {
								"a code example": "TCqxVW6q9f/2FFZAJjnmVrGPVRh5Nq2/f6lIj4vvvrQ="
							}
							multi_step: {
								hash:       "CB8KK93245GKA8B73E5AS6QESTN86I65AKP7QDDSJG0Q2VI0QMN0===="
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
