package site
{
	content: {
		docs: {
			howto: {
				"try-aliasv2-experiment": {
					page: {
						cache: {
							upload: {
								"1 old": "kciT3BkQ+8jHrGWH6+JsPcNguappU++vJB21HTIYXx0="
								"1 new": "zzwAtZyJnvtrjP/0Pd037Ifv5bQ/VVTzu1xE+L8jBUM="
							}
							code: {
								"2 new": "gG3+4Pg1xTGToM5ymleJlraenRdamcz63P7v1ysHfuc="
							}
							multi_step: {
								hash:       "R81JO6R2VEVD99M98FGTMBJ8OMO6LELSBCQ6B87UCLAA569VRFM0===="
								scriptHash: "I147I73HFES9LFR22Q2QLUR5KI34A72UOO6DNK5V0V3582HB4B60===="
								steps: [{
									doc:      ""
									cmd:      "export PATH=/cues/v0.19.0-0.dev.0.20261217235355-c6a22c6c282d:$PATH"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue mod init --language-version=v0.17.0 example.com"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cp current-syntax.cue experimental-syntax.cue"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue fix --exp=aliasv2 experimental-syntax.cue"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export current-syntax.cue --out yaml"
									exitCode: 0
									output: """
											-foo: 42
											b: 43
											c:
											  foo:
											    id: foo
											d:
											  e: 45
											  g: 44
											h:
											  foo:
											    i: 47
											    j: 46
											k:
											  foo:
											    m: 49
											    p: 48

											"""
								}, {
									doc:      ""
									cmd:      "cue export experimental-syntax.cue --out yaml"
									exitCode: 0
									output: """
											-foo: 42
											b: 43
											c:
											  foo:
											    id: foo
											d:
											  e: 45
											  g: 44
											h:
											  foo:
											    i: 47
											    j: 46
											k:
											  foo:
											    m: 49
											    p: 48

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
