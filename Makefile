BINARY_NAME=modus
VERSION?=dev
LDFLAGS=-ldflags "-X main.version=$(VERSION)"

.PHONY: build test test-verbose test-cover test-race test-golden-update lint clean

build:
	go build $(LDFLAGS) -o bin/$(BINARY_NAME) ./cmd/modus

test:
	go test ./...

test-verbose:
	go test -v ./...

test-cover:
	go test -coverprofile=coverage.out ./...
	go tool cover -html=coverage.out -o coverage.html

test-race:
	go test -race ./...

test-golden-update:
	UPDATE_GOLDEN=1 go test ./...

lint:
	golangci-lint run ./...

clean:
	rm -rf bin/ coverage.out coverage.html dist/
