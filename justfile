set shell := ["bash", "-cuo", "pipefail"]
[private]
default:
	@just --list

check: fmt-check lint test build
all: check docker-build build-release

fmt-check:
	./scripts/fmt-check.sh
lint:
	./scripts/lint.sh
test:
	./scripts/test.sh
build:
	./scripts/build.sh

tidy:
	go mod tidy
	go mod tidy -C tools

build-release:
	go tool -modfile=tools/go.mod goreleaser release --snapshot --clean --skip=publish

run *args:
	go run ./app {{args}}

release:
	./scripts/create-release.sh

clean:
	rm -rf *.log target test-* dist

docker-build:
	./scripts/docker-build.sh

docker-run:
	docker run -p 8080:8080 siakhooi/fibo-planner

curl-ws:
	curl -sS -N  ws://localhost:8080/ws

websocat-ws:
	websocat ws://localhost:8080/ws

ico:
	magick -background none app/favicon.svg -define icon:auto-resize=32,16 app/favicon.ico