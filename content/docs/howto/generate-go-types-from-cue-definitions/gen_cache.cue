package site
{
	content: {
		docs: {
			howto: {
				"generate-go-types-from-cue-definitions": {
					page: {
						cache: {
							upload: {
								"example 1":              "04YKxSQT5ONu6NS9YnTi5kT6LU5jT05OOIhWD2TQNfA="
								"cue_types_gen.go 1":     "WZi1ALZOhxcEVxS97vw5ntcJuNsuei4WgrgZaZZfw7k="
								"example 2":              "eMLgzwYBxgYcgpKyqHYP9PqEB99VmC/dpo7Tu4AB7rw="
								"cue_types_pet_gen.go 2": "hWXI+b91onRweAq6ZkYSUzetTWFoCSC1+bt93hMU7RM="
							}
							multi_step: {
								hash:       "AN2LE5QJFVK0GH4H0H9SHPLPEU22QDK1NEDJV4NS6IM4QJFOKUQG===="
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
