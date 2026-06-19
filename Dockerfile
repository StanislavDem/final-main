FROM golang:1.26.2 AS builder

WORKDIR /app

COPY . .

RUN go mod tidy

# Собираем бинарник
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o main .

# Финальный образ
FROM debian:bookworm-slim

WORKDIR /app

# Копируем бинарник и базу
COPY --from=builder /app/main .
COPY tracker.db .

CMD ["./main"]