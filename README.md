# redis_monitor

`redis_monitor` reads `redis-cli monitor` output from stdin and prints rolling top lists for Redis database, command, key, client IP, and client host activity.

## Run

With a local Go toolchain:

```bash
go run . -interval 5s -top 10
```

With Redis monitor input:

```bash
redis-cli -h 127.0.0.1 -p 6379 -a "$REDIS_PASSWORD" monitor | go run . -interval 5s -top 10
```

After building:

```bash
make build
redis-cli -h 127.0.0.1 -p 6379 -a "$REDIS_PASSWORD" monitor | ./redis_monitor
```

## Docker

Build once:

```bash
docker build -t redis-monitor .
```

Run against Redis on the host:

```bash
redis-cli -h 127.0.0.1 -p 6379 -a "$REDIS_PASSWORD" monitor | docker run --rm -i redis-monitor
```

Run with a Redis container on the same Docker network:

```bash
docker run --rm -i redis-monitor -interval 10s -top 20
```

## Release Builds

```bash
make build-all
```

Outputs are written to `dist/` for macOS and Linux on amd64/arm64.

## Options

- `-interval`: summary print interval, default `5s`
- `-top`: number of items to show in each category, default `10`
