package site
{
	content: {
		docs: {
			concept: {
				faq: {
					"removing-list-arithmetic-operators-v0.11": {
						page: {
							cache: {
								upload: {
									removed:                 "SbHIAEyyV5U/tfJO57XFjm8ZXTIWXEuV8TcBJLP6iUM="
									changes:                 "y886vw870aCYMFPL4LKCkxmYlk0zl8glBxMpsoz5cPA="
									"changes: updated file": "Xet9Y0qCK3Aiblw83botBKMWwnXRdWJhZ03Y02dHIfo="
									"references: broken":    "clU2WK7gWv5rZhxob+HLsoINN8PuftyltE1wAE73pW0="
									"references: fixed":     "D//oKJNAp3FIOqj7olkoQ9OB1A8L36d6igyCxGRr8xI="
								}
								multi_step: {
									hash:       "7SLHCJTQFU5SM7JB3V5DLF2R1BFIG5KHE25UJQB6N9I4UU54SMTG===="
									scriptHash: "CQLN0JB91J0J500G73ET7JLAEUQ73QC37IB3PEFB4O462O83DV2G===="
									steps: [{
										doc:      ""
										cmd:      "cue vet -c list-arithmetic.cue"
										exitCode: 1
										output: """
												A: Multiplication of lists is superseded by list.Repeat; see https://cuelang.org/e/v0.11-list-arithmetic:
												    ./list-arithmetic.cue:1:4
												B: Addition of lists is superseded by list.Concat; see https://cuelang.org/e/v0.11-list-arithmetic:
												    ./list-arithmetic.cue:2:4

												"""
									}, {
										doc:      ""
										cmd:      "cue fix changes-required.cue"
										exitCode: 0
										output:   ""
									}, {
										doc:      ""
										cmd:      "cue vet -c references.cue"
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
}
