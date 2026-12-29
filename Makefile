.PHONY: check lint types fmt install dev run image

# Everything CI checks
check: lint types

# Formatting and lint rules
lint:
	pnpm exec prettier --check .
	pnpm exec eslint .

# Types, strict
types:
	pnpm exec astro check

# Format, and fix what lints
fmt:
	pnpm exec prettier --write .
	pnpm exec eslint --fix .

# Install the locked dependencies
install:
	pnpm install --frozen-lockfile

# The whole dev stack, through process-compose
dev: install
	process-compose up

# The site alone
run:
	pnpm exec astro dev

# Build the production image
image:
	docker build --tag index:local .
