package site
{
	content: {
		docs: {
			concept: {
				"using-the-cue-export-command": {
					inputs: {
						page: {
							cache: {
								code: {
									"cue export # package x1":                                   "lC4XyBxwFvJ1/Pu4woI2mxzRNWC48P7pC3ZZJdEDjno="
									"! cue export # package x2":                                 "DiKP9RErMUMkAgLfhT3LfWTDps2mvXoKegfz189FolA="
									"cue export . # package x1":                                 "AvOdMLtoTnDd5rSeaWGzwNKVKFlRIUmmRtdXtY2el84="
									"cue export .:one":                                          "rLOjTbFnfEp3Z5LIsxuvgNXZ9gQ2VVZaP5cUYWQRJVI="
									"cue export data.yaml":                                      "aLBGJJvatf1pJMj14vG9ScUVG8+7LFHw49+eOrubO4w="
									"cue export yaml: some.yaml.data":                           "v1+yhVaLJ8XoxZSJK5r5My1cm/+29NTZixM6Tr48A5I="
									"cue export .:one .:two .:three":                            "qa2aPkVByc3S294+BJD7ncsmxKYEPQlmZ1VhDbeegTE="
									"cue export package + package file + data + packageless":    "jPajAhiGUiEL13Uxi4lKePaJRvB/ZMtzWYAFn2GoL6s="
									"package file + data":                                       "yGuz0yblbwMJkk4K8H0UTGGabovOXPLM7sH5nSYRCVM="
									"cue export package + 2x package file + data + packageless": "QM83XZ3mKxNhYe+3HWvt89NsYtiMoHK/0EGunKcyJt4="
									"data file inputs":                                          "xsYTKiTwfu24Kuu3s5N9zJkDYnGYb3upxf5nhRLqrWM="
									"data file inputs failure":                                  "9yRwOxLbtnf8W7u8A1CnpXDJ9EtbeSly5svMYGETLkc="
									"constraint file validating data":                           "pPjMA71La149w+eFPrgPR1LprzEvz2vbWvk8XZQl3qM="
									"constraint file exported as data":                          "+QnJtBfW7YXSZXFiWjODlicmTY72jJu72eemyCHD4PE="
									"-l static single":                                          "pO4cfPU0OsbVg0a3tqHE/mPW6KuZwNLvVOl5BmZQk1w="
									"-l static multiple":                                        "LKAoWJX3ga+GspaPncQ4PiTL21BfWORTUfdYOI5lliU="
									"-l static multiple files":                                  "Qq0yA5xn8gmUQhDXrJUW3IvqA/5Ecbapj2k7BZR3WGs="
									"-l dynamic single":                                         "XA8CQ7W3tMD4Pm9ORUKQDG7/wXB2oPpPrhEmqaddzEg="
									"-l dynamic single with function":                           "4ew6Uby0VayjboRfXRQoh1rF0/IrNXnIjDLS651Ywvs="
									"-l dynamic --with-context":                                 "H8zdfO4kqCVAj5scy3KlAOw7eGsOYFlc08A9cnXdyfI="
									"multi-doc merge":                                           "sxPwblBDxcn5fborCj9zi1fYWKlZCZ0k/p3/lDkiAi4="
									"multi-doc list":                                            "Uft+Er3WSBzV68eOe3yGGkZiTGCRS71NS0+Y2UaQYeI="
								}
								upload: {
									"stdin data": "/UldDd6nUMG+2fZ62LmfnnZqfaAbWoykyQzbGL6SeLE="
								}
								multi_step: {
									hash:       "92JF2EMNQSHSPSJ5RL4C7I4HP6CF1IN7S3K3878R0RC88C834TPG===="
									scriptHash: "MJUN7HPDDME4DUAPEGT4MCDV62AAPOJFS9U7BF2FN1RBTEVKIH9G===="
									steps: [{
										doc:      ""
										cmd:      "cat data.yml | cue export yaml: -"
										exitCode: 0
										output: """
												{
												    "A": [
												        "b",
												        "c"
												    ]
												}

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
}
