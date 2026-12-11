.PHONY: help install fmt check dev run image

.DEFAULT_GOAL := help

help:
	@grep -hE '^[a-z][a-z-]*:.*## ' $(MAKEFILE_LIST) \
	  | sed -e 's/:[^#]*## /|/' \
	  | awk -F'|' '{printf "  %-10s %s\n", $$1, $$2}'

install:
	npm ci

fmt:
	npx prettier --write .

check:
	npx prettier --check .

dev:
	process-compose up

run:
	npx astro dev

image:
	docker build -t index .
	docker run --rm -p 8088:80 index
