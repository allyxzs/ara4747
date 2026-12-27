CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4747-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4747 demo
grafico:
	./bin/ara4747 grafico assets/grafico.svg
serve:
	./bin/ara4747 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4747 demo
	./bin/ara4747 grafico /tmp/ara4747-grafico.svg
	diff assets/grafico.svg /tmp/ara4747-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4747-bin
clean:
	rm -f bin/ara4747-bin
