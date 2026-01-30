FROM golang:1.23-alpine AS builder
ARG VERSION=${VERSION}
WORKDIR /usr/src/app
# Устанавливаем зависимости системы (если нужны)
RUN apk add --no-cache ca-certificates wget
# Копируем go.mod и go.sum отдельно для кэша зависимостей
COPY go.mod go.sum ./
# Загружаем зависимости (кэшируется между сборками)
RUN go mod download
COPY . .
RUN wget -O YandexInternalRootCA.crt https://storage.yandexcloud.net/cloud-certs/CA.pem
# Собираем бинарник
RUN go build -ldflags="-X main.Version=${VERSION}" -o momo-store ./cmd/api

FROM alpine:3.18 AS runtime
ARG VERSION=${VERSION}

WORKDIR /app
# Системные зависимости (для сертификатов)
RUN apk add --no-cache ca-certificates
RUN apk add --no-cache curl
# Копируем бинарник и сертификат из builder
COPY --from=builder /usr/src/app/momo-store ./momo-store
COPY --from=builder /usr/src/app/YandexInternalRootCA.crt ./YandexInternalRootCA.crt
# Устанавливаем права
RUN addgroup -S appuser && adduser -S -G appuser appuser \
    && chown appuser:appuser ./momo-store ./YandexInternalRootCA.crt

EXPOSE 8081
USER appuser

ENTRYPOINT ["./momo-store"]
