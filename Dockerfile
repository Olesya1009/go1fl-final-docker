# ===== ЭТАП 1: СБОРКА =====
FROM golang:1.22-alpine AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o app .

# ===== ЭТАП 2: ФИНАЛЬНЫЙ ОБРАЗ =====
FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/app .
COPY --from=builder /app/tracker.db .

CMD ["./app"]
