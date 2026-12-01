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
									"cue export # package x1":                                   "cgaYhbZrSDmPRI6UVwe4u+mn3xC4YtRHA4Lq+gMSMLQ="
									"! cue export # package x2":                                 "mSRsBMZWMZNrowo9AE/uW14H7z5LmShO44h/KDm3jFc="
									"cue export . # package x1":                                 "opkyUHZvmLYTZaLBVwm1cndbPneG0mtm31zouumEZ/s="
									"cue export .:one":                                          "0/Dm/B1dYnC5Zd2lHfy/oREyWIQepft9rR37X1lmcuE="
									"cue export data.yaml":                                      "l2pkyM2FIgVdCUpaE4cqD6G5aL5nF7zhHyIA3jv812M="
									"cue export yaml: some.yaml.data":                           "zJWPDHm+hoczh7qqNrdxqrwDkAheVXKisQ8Pebcm9og="
									"cue export .:one .:two .:three":                            "dKfgxWZT4Fvo0UM1BFTCBou538dbF4OOh2LkcoKKdL4="
									"cue export package + package file + data + packageless":    "1sENCyNfeQhTPzvHpOjcfkWzWW8ZbFyVkhyRZBUGQqk="
									"package file + data":                                       "aRK2RYX03DPT+XcAFh3+ArhEUR2R3vD7uog6Qug5gM4="
									"cue export package + 2x package file + data + packageless": "pyHGcy8t/oA7BJ0iT9WwGT62iAFbrebfWqeNYyoHdyU="
									"data file inputs":                                          "AOe5Tz/9XUp0ZcN1LuhU5rHxRoq8YuGqcHLmdmKp9NY="
									"data file inputs failure":                                  "3vXtIzqj5b1ARVWNZf+AFQYvGHCr61JajDERVF8f+BM="
									"constraint file validating data":                           "cfVJVZf2G8OLssk2mJ2MgUDwgzVfQ7W87i+pRbpgxxc="
									"constraint file exported as data":                          "fWDkDrR52FA+gOYYN4JZvCrjBQ2UqAsPu8XO6q3fJig="
									"-l static single":                                          "CFrDWfl5g19RIUpea84X9bt09Z4qnNyml/sIsjsGzJg="
									"-l static multiple":                                        "D0LI3pud9US8zoOs1D+l7MpWSU/7c8P6VCxlHrs1Kp4="
									"-l static multiple files":                                  "9q/YVPI27oZtgbKdH062plrUMtsSm0eWMxhTOEvubEA="
									"-l dynamic single":                                         "E6ytOiEAX4GtQpEiRko7oEvXHTK2CAmEgGfy7RaLzoI="
									"-l dynamic single with function":                           "lm3JJxFkcfyJrYY0rCIxzogVp3bvy81rF0nRsgtKTfw="
									"-l dynamic --with-context":                                 "zPSJReOwzelwDuB4IS6CvDkXtE8+y44YqJIP/qdlsXw="
									"multi-doc merge":                                           "ggyo9raMUYKvEsmTlqs7sIPB5nNHqjS34p69Ie6/RWA="
									"multi-doc list":                                            "T8URjZugBcJO+o9P4tq/ESQ04fPWVMykL1oipWIWEuI="
								}
								upload: {
									"stdin data": "xP8pwk3ZX2mSdp83zMf06Hoi7hystQKDTbAzTAzS2aw="
								}
								multi_step: {
									hash:       "ESQB0LB897583BTGIOSOVN0O6LCHVIS5QN0J6Q9QUL1PVNVFHD20===="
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
