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
									"cue export # package x1":                                   "KXufIlcJBiUIBFQCmb9nC7OBm/nosGoxhlCCwEJ3Bx0="
									"! cue export # package x2":                                 "oVwzy6gyi/BJYMS5rKbPMcujCCJhUE92M15bfWw38ag="
									"cue export . # package x1":                                 "xXJMX2l6/bZI5fhCxjHfbJzH7Ly4xzl+4+PIiQOGrQg="
									"cue export .:one":                                          "m6tNwPdyldVA+lObiuk1HZ1cZyJ42N75cAPnTGEjNnc="
									"cue export data.yaml":                                      "fcehUBGSI/Ix4Qg8Z8LNqF6rEphEnC0ZXKYlsYilJWg="
									"cue export yaml: some.yaml.data":                           "rj07136qsJBjGTdnV3JxSL6i/olTwgGNoZI4AWwv7rw="
									"cue export .:one .:two .:three":                            "aALu4JuToAMXjlG/4SrQIQda8byscM2JZem4flmhvAw="
									"cue export package + package file + data + packageless":    "zsvBOQdabNZXlymd3t+XiQgPxhTuVwT4G3YQjUNEftA="
									"package file + data":                                       "JG/noEiXV5GvsEDchMPfoyeQ0pi1OSq9+U/7wgZ8T6A="
									"cue export package + 2x package file + data + packageless": "HjNBSfShrg/wDokMHYc8XYUSrOqDq9GRl0fBNlY+o8s="
									"data file inputs":                                          "20u4F8XX04XhDcNRkNgLfOoiXw6P7pmgW+y1VMak0tU="
									"data file inputs failure":                                  "ctN8rZ+yUBL0siPC6haZVGby5/Gbjlg7QrlMcoHCvIc="
									"constraint file validating data":                           "+hM5T4kPOgPuGpn0YN+fSRyxZB5Lq529KCCqWsxewf0="
									"constraint file exported as data":                          "pmI+ynFmkZ41Ms2KrxW2TE5oDYd+YFQtC9sCw8PddEU="
									"-l static single":                                          "oIz0RD2N1yM2cNxT40tCl3SVGoBYvTlxVIG5JMg8oPs="
									"-l static multiple":                                        "dCpc7UoBEBs6cYdME+r4gjea3YnwxR9NBONLquDs564="
									"-l static multiple files":                                  "XDAGu0IpLsaKB1NhJDjWu6ZWxRmmUuKv0dfCcMU8tik="
									"-l dynamic single":                                         "XVCNFMQA0vvXL0Q05eQXJv2DBPWWMyPjARVRpjJAMm0="
									"-l dynamic single with function":                           "OK/S7R9Hxngur7MthvLXDRTGBmlCo4mrehrCY4BAWYw="
									"-l dynamic --with-context":                                 "3+QFEm8B3ig/sAjbrwwAuP8BJKZIimZ2gVdil+8WBKQ="
									"multi-doc merge":                                           "GThni2d3JrI8c52PGiC9r2iYbhksbZY7en4Q8WIPU4w="
									"multi-doc list":                                            "v3KHVLvXB6KsmFGdONhpLwqAGgru+fIG1JHBMDsazpw="
								}
								upload: {
									"stdin data": "3859PnIPPRHpSaiyYptEz7ohPxfAiQMetyQvl4qg+Nc="
								}
								multi_step: {
									hash:       "R6AGCU2PUV7P3VQNUMFHQLSGPSNOCIJ28QDT496NH3E9M4L63LP0===="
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
