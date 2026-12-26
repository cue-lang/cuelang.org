package site
{
	content: {
		docs: {
			howto: {
				"generate-go-types-from-cue-definitions": {
					page: {
						cache: {
							upload: {
								"example 1":              "WMa/aIPdNIoO7I+TOesfnmVo9bgUwLtSSx8pXhoFTPM="
								"cue_types_gen.go 1":     "RwWpceQmJckLmuXXDSkmVUfMSBKDMhT72DAlSqIk0rM="
								"example 2":              "iWx5a224P3ElbXccrKKWhvbjhZYNP9792WVtt+YzE8c="
								"cue_types_pet_gen.go 2": "BuOC6opH3QEr1BmgDEZeuDXDBEojN4PtHMrsvV7jK48="
							}
							multi_step: {
								hash:       "T7N050R0LH2GJHVEUEFH7HL1C6BGBTM97158EKDKQGFLJM8K80DG===="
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
