BINARY := redis_monitor
DIST := dist

.PHONY: build test clean build-all docker

build:
	go build -trimpath -o $(BINARY) .

test:
	go test ./...

clean:
	rm -rf $(DIST) $(BINARY) $(BINARY).exe

build-all:
	mkdir -p $(DIST)
	GOOS=darwin GOARCH=arm64 go build -trimpath -ldflags="-s -w" -o $(DIST)/$(BINARY)-darwin-arm64 .
	GOOS=darwin GOARCH=amd64 go build -trimpath -ldflags="-s -w" -o $(DIST)/$(BINARY)-darwin-amd64 .
	GOOS=linux GOARCH=amd64 go build -trimpath -ldflags="-s -w" -o $(DIST)/$(BINARY)-linux-amd64 .
	GOOS=linux GOARCH=arm64 go build -trimpath -ldflags="-s -w" -o $(DIST)/$(BINARY)-linux-arm64 .

docker:
	docker build -t redis-monitor .
