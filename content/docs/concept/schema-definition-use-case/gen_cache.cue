package site
{
	content: {
		docs: {
			concept: {
				"schema-definition-use-case": {
					page: {
						cache: {
							upload: {
								"api-cue": "tYvxqDS6stVKglbYgu4sp/hkaeaXwih9g8VXLKrvGek="
								"api-go":  "1VWfsgyTrDcMBkaq9HBBbJySBheS8nnnIL5DnmUeCcA="
							}
							code: {
								"openapi-comparison": "XrVOi5ORyC/EEl//vI8ijbT7hQ+A3D+n0iueTZPEtQg="
							}
							multi_step: {
								hash:       "P8CVUAC5GSOCVKM990S1UVO5RAAVFMFAFB1DR3BTV9DOI7FEM8RG===="
								scriptHash: "15AOJ2UHJOHOB3OVJPTKRR129SNEADV1QN35NHMS5UABIJSBNFBG===="
								steps: [{
									doc:      ""
									cmd:      "export GOMODCACHE=/caches/gomodcache"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "export GOCACHE=/caches/gobuild"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "export STATICCHECK_CACHE=/caches/staticcheck"
									exitCode: 0
									output:   ""
								}, {
									doc:      ""
									cmd:      "go mod init cue.example"
									exitCode: 0
									output: """
											go: creating new go.mod: module cue.example
											go: to add module requirements and sums:
											\tgo mod tidy

											"""
								}, {
									doc:      "#ellipsis 0"
									cmd:      "go get cuelang.org/go@v0.19.0-0.dev.0.20261231170329-e9dfd72e6650"
									exitCode: 0
									output: """
											...

											"""
								}, {
									doc:      "#ellipsis 0"
									cmd:      "go mod tidy"
									exitCode: 0
									output: """
											...

											"""
								}, {
									doc:      ""
									cmd:      "go run ."
									exitCode: 0
									output: """
											V2 is backwards compatible with V1: true
											V3 is backwards compatible with V2: false

											"""
								}, {
									doc:      ""
									cmd:      "go vet ./..."
									exitCode: 0
									output:   ""
								}, {
									doc:      "#ellipsis 0"
									cmd:      "staticcheck ./..."
									exitCode: 0
									output: """
											...

											"""
								}]
							}
						}
					}
				}
			}
		}
	}
}
