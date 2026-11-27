.PHONY: install install-release test release

install:
	cargo install --path .

install-release:
	cargo install --path . --locked --bins

test:
	cargo nextest run

release: test
	cargo release minor --execute --no-confirm
