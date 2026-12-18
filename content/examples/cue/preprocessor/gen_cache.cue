package site
{
	content: {
		examples: {
			cue: {
				preprocessor: {
					page: {
						cache: {
							upload: {
								"upload initial files":   "BsNf70df9LkFfXgRLPX8SrJDk/ASLNPz/DO+/swD8G0="
								"upload additional file": "QJQSUtcHU87noK8SU5zx9dzXg/aZhfNYe7/Ib/GU+z4="
								"a hidden file":          "fYXiAxyl1j4EVdx75pZebOCBTIPtAV8YE+Q+DOmQ5XU="
							}
							code: {
								"a code example": "0+z60HLnPW4ZhmYBcIuMNuDbVf93NeT4WyxpXhTIZpE="
							}
							multi_step: {
								hash:       "O8POB9U11OHQIA459IR6DS0C6F389I2CICKRG5CH1QIK1FLS9PQG===="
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
