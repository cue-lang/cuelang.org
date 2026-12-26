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
									removed:                 "qMowVkQ7OSS9U7XbNRAlc7Yv1PJiTkortilF//6kUAw="
									changes:                 "0cR7lAq7NIh5mw6c4JcR577P7XaVBcapLk07cIBed2g="
									"changes: updated file": "rSDu8lu8esFNxpX2XLTyhsfQD8h4y49JgSsZ3/EUFzc="
									"references: broken":    "qLQSpKP4pdhz258B6Lm/t0j/6t8vfIzvwvZRiT7XV2M="
									"references: fixed":     "bZIOpiV859cidA/HOH5jXVTKgk0LXGFz4I3fd+aFSbw="
								}
								multi_step: {
									hash:       "8JGM9HOCGPVI6AQC4V52RFHR8QHMS6EM720UND84AJR1N1IKKGQ0===="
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
