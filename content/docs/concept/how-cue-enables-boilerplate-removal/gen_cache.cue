package site
{
	content: {
		docs: {
			concept: {
				"how-cue-enables-boilerplate-removal": {
					page: {
						cache: {
							code: {
								"intro: references": "UiNUJbB84CiFZqrBaWaC7Ea2zVpGU3wzFuzdl3Nkqh8="
							}
							upload: {
								"baseline input":   "inPm4ICk6M5bLvsi+RfxtN77Xgvr29VTbP+1yYCaRJI="
								"baseline output":  "k2luauQoqMZuF2prHEBx6imvOP6eu3F1ng4TIgDDWfk="
								schema:             "K91rJw4GL/JBbiw3e6oe/SL0EaobLEX3/9vkkZ+w8hQ="
								"schema reupload":  "5aguFoMp19XRHtHKkSy21m17rY5f76BbdAslwvWBqJ0="
								"schema output":    "TG03jFDasvtKV7dr3VShELRrGnDVHKK2QJSHsgbaC3A="
								defaults:           "1VBMaNtYC2Pj9zki6EGkaUrrci0IYDyG1gPvOuo6H74="
								"defaults output":  "GDwRZurmpwtOUgmd20jsLjAqv7vgg4RZFRJOqLyDAFw="
								name:               "/c8zFfbB2U52QC24/C1nsEkJgmRvRSVdsWOa++jaJ2w="
								"name output":      "pezKocKk9sAekts2uVet0Vq15THkOYK6tooeQPrNVGc="
								"extra app":        "QHW/uepvxECKHFVM7Lnyxa3tk19dZ0KGE9S5MarmrGQ="
								"extra app output": "XIfeArCXyeHU8lI0g2rzSlR+luPf6+tTmyXmn0VSARg="
								"pre-trim source":  "97b7blheZaLHIK31h/Oejgl9SF91g0/zo4BimOJgdZE="
								"post-trim alpha":  "Lw/fdwkWxaN2kK0HtixYjoTHnvEkKeKoSqOl+d415Tc="
								"post-trim beta":   "KMiEGfaWCq/Ai/RPwbVjvGAENjvAXFNRdMnxBLKMANs="
								"post-trim gamma":  "YKESviGQ7KUjuxXnced1w/dkuVfFDbuI4EC6K2F4lRs="
								"post-trim output": "anLlK4l637FjPpWq1YJpa6m0boms2iJhGVWzkgriziM="
							}
							multi_step: {
								hash:       "TJ0P5AHJFJE3HJ12KJI7FB4JUBDIIO8SJOAIATB6D31UAAM67A60===="
								scriptHash: "KOHOSQ50PPFAKGQVSRD4I3Q7TU957F05QL50M7RAI9OC7ASE4J9G===="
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
