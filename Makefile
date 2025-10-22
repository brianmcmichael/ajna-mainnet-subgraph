SHELL := /bin/bash

.PHONY: install build deploy patch

install:
	npm install

patch:
	bash scripts/apply-graph-cli-patch.sh

build: patch
	npm run build

deploy: build
	npx graph deploy ajna-mainnet --version-label v0.0.1
