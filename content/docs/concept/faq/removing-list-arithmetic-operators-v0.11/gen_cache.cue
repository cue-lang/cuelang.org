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
									removed:                 "MyHKtTkvHlwjoxz2YEH35IlvMeP6SAeX4rSVn6K3Nyc="
									changes:                 "9TGXiLmrwYsMbkyhKVXhv3t+ucgGWKrJ7EIiJRyvoro="
									"changes: updated file": "ZpxWrE6axj8P/fxMQ4F8NhW/36Ia/co7KO2BwTAOGN4="
									"references: broken":    "NwOCen6+pGVMoh/4XMU0/NPfv/76CgJkP9NB51jEGrc="
									"references: fixed":     "B0rNaaM85RCUtO0m+YqUZPWnEpVsKl8JOhsghOmo4bo="
								}
								multi_step: {
									hash:       "3QNEQK2K3QU5M189L5O8PSBPH7RJ8AIN07HKRU5R5JOIEQCUU5OG===="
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
