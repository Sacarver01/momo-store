FROM golang:1.21-alpine AS builder
ARG VERSION=${VERSION}
WORKDIR /usr/src/app
# Устанавливаем зависимости системы (если нужны)
RUN apk add --no-cache ca-certificates wget
# Копируем go.mod и go.sum отдельно для кэша зависимостей
COPY go.mod go.sum ./
# Загружаем зависимости (кэшируется между сборками)
RUN go mod download
COPY ./src ./src
RUN wget -O YandexInternalRootCA.crt https://storage.yandexcloud.net/cloud-certs/CA.pem
# Собираем бинарник
RUN go build -ldflags="-X main.Version=${VERSION}" -o momo-store ./src

FROM alpine:3.18 AS runtime
ARG VERSION=${VERSION}
WORKDIR /app
RUN apk add --no-cache ca-certificates openjdk17-jre \
    && addgroup -S appuser \
    && adduser -S -G appuser appuser
COPY --from=builder /usr/src/app/momo-store ./momo-store
COPY --from=builder /usr/src/app/YandexInternalRootCA.crt ./YandexInternalRootCA.crt
RUN chown appuser:appuser ./momo-store ./YandexInternalRootCA.crt
# Порт приложения
EXPOSE 8080
# Пользователь
USER appuser
# Команда запуска
ENTRYPOINT ["./momo-store"]
