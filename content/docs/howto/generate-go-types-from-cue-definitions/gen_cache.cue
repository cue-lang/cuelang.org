package site
{
	content: {
		docs: {
			howto: {
				"generate-go-types-from-cue-definitions": {
					page: {
						cache: {
							upload: {
								"example 1":              "0EAXeb6sp7KUBsZwE1oKTmHvjHq4jyd0msIG2lhp8cc="
								"cue_types_gen.go 1":     "eP7FSLx00nivDceBTs1IfQit/rQKxQEjkLPqz3840LI="
								"example 2":              "rjrkFVSjfsKaw+bMH9FRUtV4Z661fk1GZNuOruJO06g="
								"cue_types_pet_gen.go 2": "GeiiCLk+RULcEOvcpNv3zHzh4doP4tAacTlOyTKu6ro="
							}
							multi_step: {
								hash:       "U6SN101VU8CSKUJ1MVAM0K8BN7AHK80J7SLNIO6H5ALLA1AVKJ7G===="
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
