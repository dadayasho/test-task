FROM golang:alpine AS builder
WORKDIR /app
COPY main.go .
RUN go build -o server main.go

FROM scratch AS runner
COPY --from=builder /app/server /server
ENTRYPOINT ["/server"]