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
									"cue export # package x1":                                   "nKh2Bpali4haSb9bWUR19byIYSGDdx7ZsxxISPNnI80="
									"! cue export # package x2":                                 "/kvs+VwxTjqRw4DVgWPevJL4aq3Y/AhTU8lSZc3kmX4="
									"cue export . # package x1":                                 "KLN0iZYGCHZiK4C6ZrwkDlpTDTNYagrhdAY7jwqDnd0="
									"cue export .:one":                                          "pqGpML+Vvsdg5Wc8gHvknjQg43SY086YrKGPoQ0c538="
									"cue export data.yaml":                                      "KNsiHytmWd5lMDkt6SLct30kWaCq3ZWWX2WEriHOzpE="
									"cue export yaml: some.yaml.data":                           "fRMskn8aGrXQ4UdtHtK0bmrDCqd0apNsMOb5V9Ne8uI="
									"cue export .:one .:two .:three":                            "zflHALGrssaf8jWx5sBhqV9eTE7sqwFvkDf8PsOyZJQ="
									"cue export package + package file + data + packageless":    "bSmltYggyun+yuEaK6fqkrV5K7W6kbyd8Mt0C7u9yL0="
									"package file + data":                                       "F2i1dqrXBBge7VGwHwmMEsH9AItJ30iXtYAIyXYbBic="
									"cue export package + 2x package file + data + packageless": "EPIgXAocmgnJ3mQT+jvMx4HDFO3IHGI7ft3F72OfyA0="
									"data file inputs":                                          "bLHWOAAYihkM/w1h4Q6zWzhAj61tMvZt9DjpFECbsvo="
									"data file inputs failure":                                  "WNs8Who8HS7qVn/DuZwllXQ5HN9e4rKG6eypw2lfVCU="
									"constraint file validating data":                           "ltPcnS3/r88DJFkstm3/7pmF3fc2Pjsasa9IdcaBXec="
									"constraint file exported as data":                          "cEbswdVOYZ+ydSsQoQYZkTYXWoO/NulXwDdIIdTtgvw="
									"-l static single":                                          "rBlZKNP5AapkBIQCnqCm9GdIFUUkQqjfc0Dxob1V3/c="
									"-l static multiple":                                        "9RZC+RTozqwQF3vwU3tGbDVNHhDE2/tPto9kQiEFBX8="
									"-l static multiple files":                                  "NclcvXO9rsU/1k/we2SoUt7ydfT6wrTQWDFYReE225g="
									"-l dynamic single":                                         "KeCB6ZDiI1ZPaZOnTwMPzTN82l4vl03n47piaiyP/mo="
									"-l dynamic single with function":                           "b6mzID7EE8+9xwlcYFbHsdHKC92dUFjuq3p/NIC1v2A="
									"-l dynamic --with-context":                                 "OMLbbdUDccHfnmdisYUbEP59HHMvjbBtRf4wkM1uzRM="
									"multi-doc merge":                                           "1a0IEtsd5Mh50h2G/fnpbTh7zkL+VOF2AhZqtuUJ/tE="
									"multi-doc list":                                            "0KVIyVhxxXVXEbYUpqkgs4Uj9oZ1T/z39kvc0bUynOs="
								}
								upload: {
									"stdin data": "Uz+50RrBj98WA4wjFzRJPCaaBGen8T6eBKRvDlqBvGc="
								}
								multi_step: {
									hash:       "VMHD0ST439VH8TN6RUCVHSPMRI5GDIUFEA72QSGHUBIOBRNOB1QG===="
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
