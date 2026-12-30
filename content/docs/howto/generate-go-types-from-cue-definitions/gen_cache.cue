package site
{
	content: {
		docs: {
			howto: {
				"generate-go-types-from-cue-definitions": {
					page: {
						cache: {
							upload: {
								"example 1":              "fFmBBnwLvMmsTPwk4LASHADu8TeT6jI0Di2OiO21DoI="
								"cue_types_gen.go 1":     "VjkGzLtRNxP9WqiEOjqjLeUoE7CF8CNRd+4+bXyowk8="
								"example 2":              "IghpUWllx/FOkZcOnSI4kEUji18tjOjEIp7hseiCXlw="
								"cue_types_pet_gen.go 2": "6ulM/5yxcm+YJnZtwKataIRVnEJTjQkni+qHs9IfWLY="
							}
							multi_step: {
								hash:       "FSADPRMK6P3IG1P1ISPMQSIV80OABQDVHOKGLQT104LDJ0P58VVG===="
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
