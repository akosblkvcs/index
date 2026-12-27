.PHONY: check lint fmt install dev run image

# Everything CI checks
check: lint

# Formatting
lint:
	pnpm exec prettier --check .

# Format
fmt:
	pnpm exec prettier --write .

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
