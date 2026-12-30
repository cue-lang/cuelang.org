package site
{
	content: {
		docs: {
			howto: {
				"validate-yaml-using-cue": {
					page: {
						cache: {
							upload: {
								"initial x.yaml": "PBtlAv+sIOQ3do/7iqQyLaUNY2OsWzR95Bpd95aOpOI="
								"initial x.cue":  "Tnc9xqfyCgdorJvY1h4mjsT74pqbFeD6yUmf2C9DHAA="
								"another person": "VYG5/QSs3U9NbX4X146AJYeolfRx6eFqXa/CV474P+Y="
								"fixed yaml":     "6nK3IsU4gYN9K83QFNg1RcqnL+rnkcecUBVbtgAmj9c="
							}
							multi_step: {
								hash:       "8H0J85J55VQG9B2A2VTS53IP582PTBORV64FACPE5C7UL9ELTU30===="
								scriptHash: "C4EFM89Q7KNVBA7IOJ3DV94IERP38E0P6JP82M64M56U8OD3P5B0===="
								steps: [{
									doc:      ""
									cmd:      "cue vet -c x.cue x.yaml"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue vet -c x.cue x.yaml"
									exitCode: 1
									output: """
											people.Rob.age: conflicting values 42.2 and int (mismatched types float and int):
											    ./x.cue:3:11
											    ./x.cue:7:21
											    ./x.yaml:12:10

											"""
								}, {
									doc:      ""
									cmd:      "cue vet -c x.cue x.yaml"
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
