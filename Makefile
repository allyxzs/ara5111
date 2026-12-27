CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5111-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5111 demo
grafico:
	./bin/ara5111 grafico assets/grafico.svg
serve:
	./bin/ara5111 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5111 demo
	./bin/ara5111 grafico /tmp/ara5111-grafico.svg
	diff assets/grafico.svg /tmp/ara5111-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5111-bin
clean:
	rm -f bin/ara5111-bin
