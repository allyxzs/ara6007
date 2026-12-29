CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6007-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6007 demo
grafico:
	./bin/ara6007 grafico assets/grafico.svg
serve:
	./bin/ara6007 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6007 demo
	./bin/ara6007 grafico /tmp/ara6007-grafico.svg
	diff assets/grafico.svg /tmp/ara6007-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6007-bin
clean:
	rm -f bin/ara6007-bin
