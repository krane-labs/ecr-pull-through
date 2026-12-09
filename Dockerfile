FROM golang:1.27-alpine

WORKDIR /app

COPY . .

RUN CGO_ENABLED=0 GOARCH=amd64 GOOS=linux go build -o bin/mutation-webhook ./cmd

FROM gcr.io/distroless/base-debian13

COPY --from=0 /app/bin/mutation-webhook /

ENTRYPOINT [ "/mutation-webhook" ]
