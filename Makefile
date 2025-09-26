.PHONY: default dev build

default: dev

dev:
	./dev.sh

build:
	nix develop .#build
