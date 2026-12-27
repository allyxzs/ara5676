CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5676-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5676 demo
grafico:
	./bin/ara5676 grafico assets/grafico.svg
serve:
	./bin/ara5676 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5676 demo
	./bin/ara5676 grafico /tmp/ara5676-grafico.svg
	diff assets/grafico.svg /tmp/ara5676-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5676-bin
clean:
	rm -f bin/ara5676-bin
