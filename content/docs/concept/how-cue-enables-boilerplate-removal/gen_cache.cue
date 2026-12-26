package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-boilerplate-removal": {
					page: {
						cache: {
							code: {
								"intro: references": "VSoylejTl147T51ym85Q4be86ZdGJM2eRzH4viNq1uY="
							}
							upload: {
								"baseline input":   "a0M3yS9c5HVHyW8CJfJtrCYnW0KuuUgLEVbDKmFM2ek="
								"baseline output":  "3yR3fdeeCV5vnEnjFqEetZf/Sp5uG8W4olmgY8O8Snk="
								schema:             "B7WbGi/NRPMI4f0LUITB0oCmZOLKe4GIcYD/vO8LldE="
								"schema reupload":  "rP6cPp2Ja5sdiPLwWbaFaMYMXH5JaXkZZqWfrBeI7gc="
								"schema output":    "1VNnS7K6qALfxiHoFhUi2PZbqK/kjk6aZZxqn4YhxIU="
								defaults:           "whPfHuAvwImoFHgMI6lZ2CkDHtrqoAika7lvm6hMWPU="
								"defaults output":  "WOZYhC7aGQNDGq+241DQGCKXY57/ZmAXGYinGR9Nxqg="
								name:               "Uw6wkZLhpEIsUBxm94wuvw86hndGYUxXJMdXifiP71c="
								"name output":      "IWvB3IfSlhxsnJcGaknoPFf+iZBcYUEEHlHFtXbJLtE="
								"extra app":        "HCGWJRxF75T2GPoe7QcitoRqHZjWdHbpfYuH4jTkmFc="
								"extra app output": "XBBSW0ymEu5q8ccGJjvwrReCGne+nbA7zVvjxgmZ2bI="
								"pre-trim source":  "Hwp/pq6LHdx18NRY3I7RbgUABRg+uwlQaafNd4ixA8I="
								"post-trim alpha":  "XGkiHnMwjmlXzKibsqD1QX1wN/oTgHnzIrQTGtfUicY="
								"post-trim beta":   "Dva+qG5vJL6XUOaiRGVweoxR3Wuaty1Vth1OeK8L4r4="
								"post-trim gamma":  "YQ16svwsnnAGTO3QhKTMJ6MHvWduJrxY8a7RxY2JSlk="
								"post-trim output": "JaSN0LaymlZsIPBegYXnhAUAf3A+i6Y6Zxx5dwEDRFY="
							}
							multi_step: {
								hash:       "MH585CHF37COPSVQUALPOPFGJHQ9AHOB6175893KFRDRK18849DG===="
								scriptHash: "JIPADP79TIMUIMVVO8STGAUSB5BK8PD9HO8VR1AGQAL09MO36AU0===="
								steps: [{
									doc:      ""
									cmd:      "cue export -o configuration.yml"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 1
									output: """
											app.alpha.port: conflicting values "8080" and int (mismatched types string and int):
											    ./a.cue:3:13
											    ./a.cue:6:12
											    ./schema.cue:6:13

											"""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue trim"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}]
							}
						}
					}
				}
			}
		}
	}
}
