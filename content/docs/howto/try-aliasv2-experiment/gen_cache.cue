package site
{
	content: {
		docs: {
			howto: {
				"try-aliasv2-experiment": {
					page: {
						cache: {
							upload: {
								"1 old": "a61eXQ+Z/34UOtSsrAq9Dg0roxXac98czJ9JewGubYo="
								"1 new": "EyUIJOXC9LP4G0Ohe/7tRQ0PdWbgx/I/pW0mo1Yi7dE="
							}
							code: {
								"2 new": "PgPsHCyIVXT4PVdcoHg3/uql8inLifsfdufmSzAeHxw="
							}
							multi_step: {
								hash:       "J3MT1TEGIVGBRUTSCDS5URAH3TJHJ3UNPVGSCA0LEN2NMKKFCRPG===="
								scriptHash: "M6D08O3EP0H8BUCRHB0H1MKJEDBED1F2P9HRR9TSF72T5IMMFTBG===="
								steps: [{
									doc:      ""
									cmd:      "export PATH=/cues/v0.19.0-0.dev.0.20261211115340-007e51529974:$PATH"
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
