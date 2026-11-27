help:
	@echo "Generate HTML from a Bikeshed source document:"
	@echo "  make spec    Generate HTML"
	@echo "  make watch   Generate HTML each time the source changes"
	@echo "  make web     Generate HTML (without docker)"
	@echo "  make serve   Serve index.html at http://localhost:8000"

spec:
	docker run --rm --platform linux/amd64 -v "`pwd`:/spec" -w /spec netwerkdigitaalerfgoed/bikeshed:1.7.0

watch:
	docker run --rm --platform linux/amd64 -v "`pwd`:/spec" -w /spec netwerkdigitaalerfgoed/bikeshed:1.7.0 sh -c "bikeshed watch"

web:
	curl -sSf https://www.w3.org/publications/spec-generator/ -F type=bikeshed-spec -F file=@index.bs -F die-on=nothing -F output=html -o index.html

serve:
	python3 -m http.server 8000
