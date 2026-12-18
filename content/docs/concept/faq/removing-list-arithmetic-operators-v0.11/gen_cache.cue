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
									removed:                 "eZsxoIAHEiKlK4XvWli4ZPrN7rOex9pJX3Z9LYtNvCo="
									changes:                 "RxhkSLhg4ecqXRmcMk+lgr4ktOE3S9IOMZyNVHGN6Iw="
									"changes: updated file": "GY0ipKOLsKx183++4zOf4z7EeQajE8Ieacqvt9iycuo="
									"references: broken":    "alvGyFIen6o+0KjwVa4rnzSvV/cDsnyslkGUtfm2Xz0="
									"references: fixed":     "OWT6x6rgQCTBC2QeEPh19BPBZeRT4UtvL3mxv6KiIW0="
								}
								multi_step: {
									hash:       "KGN5JP4OGETUT8216D6VD1T7R07EM7HAK06ODFSHP2A6TR82A21G===="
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
