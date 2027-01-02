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
									removed:                 "JSaZcmF1qNDUdZNrSGVib81gYjNG7aGqMCfMcAU5UIc="
									changes:                 "7EgX9cGh2781IEWPu+el5UtzGW+VE8sHFV8NzA+Jexg="
									"changes: updated file": "H9ibWUKPT5Uh6bsh4Uv2Hg3eVRvRJcpUipSjMpNCamo="
									"references: broken":    "LDi6cR8ph4jrAPdA6rCUShCbCn5ACG5b96g0PAIwpYM="
									"references: fixed":     "LzakGYpz4QDGIooo+vQ64/S+2/Utudh2aL20WgrzUyA="
								}
								multi_step: {
									hash:       "MRCQ3K6NC0STFGNVLO6LTRCRFA4NTC2QO8E1GOL7BNLUE76LFKD0===="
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
