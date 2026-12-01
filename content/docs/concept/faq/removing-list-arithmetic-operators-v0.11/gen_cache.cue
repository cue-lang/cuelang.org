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
									removed:                 "BucB3vff7n1OO5DaJwZTnIXYqPRmc037NinFO9SioqA="
									changes:                 "NNmGrRS9tKugNldTrPRahmXKgKlnpcM0D2qm0XvN5uw="
									"changes: updated file": "sGkVOOof4TbN2kdimVoshTrHrUSpZ1jl4L5ho9isAoI="
									"references: broken":    "j87d/gk5cuSCLWOhE62PWHwKBGu5J6iXb2SWrcI3YmA="
									"references: fixed":     "KR9g81f8GcNTAO7UB4Buvb96D9pUt8rggW5UYBdrRsQ="
								}
								multi_step: {
									hash:       "EQTSL0VRQB09I154FNTBT5DO7JPF4K93INQ3JJ3G58NEGE4OS2I0===="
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
