FROM golang:1.22-alpine AS build

WORKDIR /src
COPY go.mod ./
COPY main.go ./
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="-s -w" -o /out/redis_monitor .

FROM alpine:3.20
COPY --from=build /out/redis_monitor /usr/local/bin/redis_monitor
ENTRYPOINT ["redis_monitor"]
