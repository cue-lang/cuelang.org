package site
{
	content: {
		docs: {
			howto: {
				"validate-yaml-using-cue": {
					page: {
						cache: {
							upload: {
								"initial x.yaml": "8P5sad0n4qUURGUetEN0IEKIw0AAgX1VlHdcDsHXqec="
								"initial x.cue":  "7VG7ugTp/xT6rTB5FCpUUjnsAJc0Wwzhzhswma2X9JI="
								"another person": "HDsAoyR72IJrsIr/gocR6/XrWqfjemVCsyucrWifjJA="
								"fixed yaml":     "WElgGDKhdigIL4NV10+F0tZKLx7gGpHbLounu9LM1SY="
							}
							multi_step: {
								hash:       "HHLAQN4GR3JAJG1E7U8D9CKR6OP3CQQ23FMFTM3VORPJV9CKTJT0===="
								scriptHash: "FCVR3RQM9KMC4K4253KBPI107J84GMJJJ8ULKG41E4AVUBFH6UUG===="
								steps: [{
									doc:      ""
									cmd:      "cue vet -c x.cue x.yaml"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue vet -c x.cue x.yaml"
									exitCode: 1
									output: """
											people.Rob.age: conflicting values 42.2 and int (mismatched types float and int):
											    ./x.cue:3:11
											    ./x.cue:7:25
											    ./x.yaml:12:10

											"""
								}, {
									doc:      ""
									cmd:      "cue vet -c x.cue x.yaml"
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
