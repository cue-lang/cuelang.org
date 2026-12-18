package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-boilerplate-removal": {
					page: {
						cache: {
							code: {
								"intro: references": "13hP0AHf/k9Le0Y1iYOorhdJDXZn1Xg+5k0YeD9jXKI="
							}
							upload: {
								"baseline input":   "lXHwClLDG78ARKXLp4k+EuCu6R4+ksK7LqWkR6JS2OU="
								"baseline output":  "DPQUvTMBjmMMWjv5Y8WGOON5QXpkz6o8zJmnhdR9Yvw="
								schema:             "GxwjQ1JLBzggEcTKEuLHr+lB+IJJ3wf3ValayOOhNJw="
								"schema reupload":  "FecjpY6GSntwgUZjBxQ4AZDpBsnaTVfj9+8/kVG8CF0="
								"schema output":    "SlNySGv5Hr0f+Iym1YXGY2NvIyXA5V/IN4oFVDvq3hM="
								defaults:           "CKpnP0XT9rQzfhlhs/cWY04BC7eL8o4+hgjpvie6KEE="
								"defaults output":  "ukvW4Bdk27Bnfqq7cmwOn0LtjlWw2FkAgmdmRI0tsrM="
								name:               "i1o3bloSIfVHzuH46Jz++QN6YfmnHRvhJy6y2nPkU3w="
								"name output":      "vd1Qe8JbAr/qJjz1d7BkJZdWSPpLzTvVuGUOQreerTA="
								"extra app":        "2jMvjEPW+tuGw8qq2+QR8lFf9tJrKK221UGBaTQByyc="
								"extra app output": "17HfZuMIka8t18pZREAtwj7RnHQv/qmehyuS9S1nEok="
								"pre-trim source":  "yZirjXgsZPeTQN/C+iAdSoQzToPXfTXC1Ph6q5iAwoo="
								"post-trim alpha":  "W2XpbKM6Yx0M6Z9qofzQE76SbLXnLrKy3SugcYqa+r8="
								"post-trim beta":   "71Qv/OabpNWOoSE43fwd6hTccmQEmm37JMfmWggCMCc="
								"post-trim gamma":  "3SQa4mGhnZ9olyiW06EP+OQ4UiDtThZNXDGeQj5R2Uo="
								"post-trim output": "bJM/2IDrsk3Ws5HwHVuc2vQzJM3ymm7VaT9BPktl0LM="
							}
							multi_step: {
								hash:       "3IIR0NRQOLMUFAP3A6EUN322EGTDMEP670U0FBIHF029KKNTK9H0===="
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
