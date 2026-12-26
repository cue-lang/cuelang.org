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
									"cue export # package x1":                                   "CBep85vtQmTZO/3GD8m4rqOWK91HaSs7zsy7LC8f6hY="
									"! cue export # package x2":                                 "6kKWSIYR0uDlIlUB8zeCetCjgn2oiq4qWid84y0XOdY="
									"cue export . # package x1":                                 "lsPqrZPDT2HqL56xHU+QOoPVdL0mHDo01akYn/4Bgow="
									"cue export .:one":                                          "+tVA2btPUk7HC2QBa5pmtnM/PLQYJy8N2Hc5C1QEHLM="
									"cue export data.yaml":                                      "dpNMMvG4iWOoxs9H1hrV0SuDekvWmdNh6/WO05pqSbw="
									"cue export yaml: some.yaml.data":                           "HRXhHGbHRex/hCle7M8tmLih0UrHwZue/i0oX5wSIyM="
									"cue export .:one .:two .:three":                            "trZRnv6S0r0Z5L2kqefXANAt47yl8ZJRGP7KUdlweHk="
									"cue export package + package file + data + packageless":    "P3pEMYI3Edd3gRvIYVmPRlM2YvjZAtWMbhNgUIY5ptY="
									"package file + data":                                       "YrxC9o6TL2xf4pXidhruq6uzVMHALbVxM57ksOsexEE="
									"cue export package + 2x package file + data + packageless": "go4ztPp8vKTngqfD6VxU64aDfLKGD+mZP1iynWhzMfY="
									"data file inputs":                                          "El6dfHJqvvrVFQEhEAd7p9YpmO0CXHdT9fAM7uykkuk="
									"data file inputs failure":                                  "vRsraxnXTqBdvIqM9/diSy1WVgU1urMT1SnMNCm1bY0="
									"constraint file validating data":                           "+LSLmpy+Xsv4VAA/q5o4MMQRSpsDC7jsOBxtXcjzAoY="
									"constraint file exported as data":                          "PRXzUgM0XMZlpkqjgqEgHM8HV5phsgofH/7lACj2qfU="
									"-l static single":                                          "LF6G3HmMb4W+RnfYJE7X1d9NFDWcuajE48SHrWq0v6o="
									"-l static multiple":                                        "ErfmkSEtkVM4CtlfJQK6GXXx7F6Becc092Z+qBPss5o="
									"-l static multiple files":                                  "SiIpzRSC9MSZg3sTO98iM5HoIi9yDVDNE54f80BpTjk="
									"-l dynamic single":                                         "IMTN+DX6D1DysV7ZUOVxcied6l+l2doRNMQjfxzAMAw="
									"-l dynamic single with function":                           "LxjNs902k88ZLAhizEWmvheV//hF1Fh2ME8Th0PD8io="
									"-l dynamic --with-context":                                 "qIVhtzlvfnG6LqLmrm8BlghQvLzI8hXFkCfFX/ZqrDo="
									"multi-doc merge":                                           "zQG8pZEGuZ3k1YFSDHEMW9ddUtDdawPYuaeizZrGmYM="
									"multi-doc list":                                            "VzjB9UZvQRPcfCvjVmAQsMZOA+7A/cvDc4ui2IUqvWA="
								}
								upload: {
									"stdin data": "QlR+AR4/Oiomcf016OHY3C0Cqc9qngf67C52FTz9a6A="
								}
								multi_step: {
									hash:       "BKTQBBFLA4IEEKC2G4AD8VAAGTL9LPE1C5ALATTH867MD2NQ9P3G===="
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
