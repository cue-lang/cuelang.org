package site
{
	content: {
		examples: {
			cue: {
				preprocessor: {
					page: {
						cache: {
							upload: {
								"upload initial files":   "n8AvU8+ZT7jnCxSgvUrylBBvpUqAFLLEKE1DTo+75mI="
								"upload additional file": "c3gjmwMY3NZZJHzr0VZwsrq7K/orgTfrWNECGbL8nug="
								"a hidden file":          "Hg7EZrmYIKt/Rg+czI63qtli69lep+P33UAZ4G+O3Do="
							}
							code: {
								"a code example": "Zydt3i8/rUQ4FH2Kwu3JedG5VSEbqjsDBKowbW64Z1g="
							}
							multi_step: {
								hash:       "AMCTKDT3OATB9UM5TUCO21V51LRQ9H3M66MNJUFFNO39KU3UJH3G===="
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
