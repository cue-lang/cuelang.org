package site
{
	content: {
		docs: {
			howto: {
				"try-aliasv2-experiment": {
					page: {
						cache: {
							upload: {
								"1 old": "oU2YpoouBmiDfRk+Z4eAglA0NQJ7uAR6RIgN7qblIR0="
								"1 new": "De4M9i5qVGyWm3ijdZ2IebWVa9J97E1aJgJLz5rT2cw="
							}
							code: {
								"2 new": "FlYxrugJFWzLwYwGRXQHERrvEESb20zC3J1EkJu4FDI="
							}
							multi_step: {
								hash:       "JUONNCNCFKHRJHRJ7PI7S73CNUV0RGB1ERB65OIKRIV1FTEA514G===="
								scriptHash: "93VP63LMALNU1VA6KF56OFICD174E2T33R103B7MLPM6QIR3QGVG===="
								steps: [{
									doc:      ""
									cmd:      "export PATH=/cues/v0.19.0-0.dev.0.20261231170329-e9dfd72e6650:$PATH"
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
