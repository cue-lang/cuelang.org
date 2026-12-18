package site
{
	content: {
		docs: {
			howto: {
				"generate-go-types-from-cue-definitions": {
					page: {
						cache: {
							upload: {
								"example 1":              "OawBAkUqE/mwzW1c8lNMXf0KWvXFcjgf96/AMHZWQHY="
								"cue_types_gen.go 1":     "Z/k6lF0GVZ6gH7pg02jlGB4FKiviPw/sMXu4pqTmhDg="
								"example 2":              "6K4zmFS+VJZutk3kJBPhdmRvhJ0ju3OxOi5lPpuEFNk="
								"cue_types_pet_gen.go 2": "YmZ4XoMG1v0YJbB/uv2Zv2O6z6utHT1OtxE2qtPl8qU="
							}
							multi_step: {
								hash:       "BR8BGTAAB6MDQS3FCLPMU81CPPQQ8A8Q60GJHCD3GPJ0G8F1L8DG===="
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
