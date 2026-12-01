package site
{
	content: {
		docs: {
			howto: {
				"generate-go-types-from-cue-definitions": {
					page: {
						cache: {
							upload: {
								"example 1":              "faZgDyP98SorZu812FN895zh815z1QaiffRuFt/ww5s="
								"cue_types_gen.go 1":     "oCWyX60DVv2Vsp3I6N03mznfumiMI+svdd6tchnmTTk="
								"example 2":              "1i+3ggXadzESPTaJ7gu03sdVdN63LJIChALAMrj5AMw="
								"cue_types_pet_gen.go 2": "l4PaZwZXExeTshwe9Tzd3H7/04jFn63+m1iCtIplSjE="
							}
							multi_step: {
								hash:       "OM8VCSS6GANKJASP2JQJVKFBNA779CQITU0HAFUJTPDVE2RV37NG===="
								scriptHash: "ENTKF17DD7DNV7030J6UPAS40QU1DIO156V282TQ7OB9E272PPE0===="
								steps: [{
									doc:      ""
									cmd:      "cue exp gengotypes ."
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue exp gengotypes ."
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue vet -c # Check we've not encoded anything odd in our CUE."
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
