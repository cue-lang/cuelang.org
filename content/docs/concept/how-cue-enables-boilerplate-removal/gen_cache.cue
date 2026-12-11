package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-boilerplate-removal": {
					page: {
						cache: {
							code: {
								"intro: references": "j+vUtlJWeBz3Vb2wvbWT3TU8dKBfmQ+xU9rRqkVD2g0="
							}
							upload: {
								"baseline input":   "ud8yPA2u0F9+iWPit2BGY69hXA4zYVAZ7osZ9llOTs0="
								"baseline output":  "6tY77/Q+537Pm6J6nyQKUk9qbkZT7++4zXRw4Y/zfJ4="
								schema:             "uTMg9ZvYngr687WlHlmRMa2B8SnkG/cydZMMft4pm0I="
								"schema reupload":  "pKNfs8POonwKYlpVw0Eimyvim9eJp9IC6mcsu+wo+TA="
								"schema output":    "jiEVUu/Z43+cT0179NCuvqlI7FJ4MybQnHVYffO0olM="
								defaults:           "aUE6czCtbnYGhP5bpOM9sS+E7O0WV+NIA9M4w+xuRgc="
								"defaults output":  "Ou2E/Pwky/H1Zm/o3UYEVXSFV8T6ADqRolq6Og5HbK0="
								name:               "pe3nm+H7J/fNUf3jXU+5/jayBPB+YzanXVy+96oIjZg="
								"name output":      "gozzRloN7Zgs+t0Q0x6eTTq7elmmfRMO3OYu1YoI70w="
								"extra app":        "XwZZaIiYmqh5TgKyWI+9QABBXPMB9cBJtsnlBgHwXaM="
								"extra app output": "A1cCMAUGRZqjBtWYuR3tx4N+goW0uimzqb290tTNzps="
								"pre-trim source":  "ndh7g60W4EeDupnKQ7y9rDK0+DGSHMofYxQUhdDGJ9Q="
								"post-trim alpha":  "T1KcLOBIVO7cNOaDo5i4ZI+tXU59hhsthxXaE+tSrn0="
								"post-trim beta":   "xpc+oILRvzdFREeBJaxp7J/q5tvAuILH8gSKleNtTuY="
								"post-trim gamma":  "r5gkuw/OniOG9+buUqW8eELzJ6K15r+JrguSdgq62KI="
								"post-trim output": "DoGNqqutSe0rXo4KdMpjh8nH7AdXcJDDqbi2f9g80z8="
							}
							multi_step: {
								hash:       "7FTMM3O59I0HAKIFS01GMAFM1GUJ0NDB7N603TT69POAUP068O5G===="
								scriptHash: "JIPADP79TIMUIMVVO8STGAUSB5BK8PD9HO8VR1AGQAL09MO36AU0===="
								steps: [{
									doc:      ""
									cmd:      "cue export -o configuration.yml"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 1
									output: """
											app.alpha.port: conflicting values "8080" and int (mismatched types string and int):
											    ./a.cue:3:13
											    ./a.cue:6:12
											    ./schema.cue:6:13

											"""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue trim"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "cue export -o configuration.yml -f"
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
