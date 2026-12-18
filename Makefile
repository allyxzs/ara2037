.PHONY: build test demo grafico serve assets check clean
build:
	./bin/ara2037 --version
test:
	node --test tests/*.test.ts
demo:
	./bin/ara2037 demo
grafico:
	./bin/ara2037 grafico assets/grafico.svg
serve:
	./bin/ara2037 serve
assets:
	python3 tools/make_assets.py
check: test
	./bin/ara2037 grafico /tmp/ara2037-grafico-check.svg
	diff assets/grafico.svg /tmp/ara2037-grafico-check.svg
	./bin/ara2037 demo > /dev/null
	./bin/ara2037 plan exemplo/items.json > /dev/null
clean:
	rm -rf node_modules dist __pycache__ tools/__pycache__
