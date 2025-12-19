# Build stage
FROM golang:1.22-alpine AS build

WORKDIR /src

# Cache deps
COPY go.mod ./
RUN go mod download

# Build
COPY . ./
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags="-s -w" -o /out/app ./...

# Runtime stage
FROM gcr.io/distroless/static-debian12:nonroot

WORKDIR /
COPY --from=build /out/app /app

EXPOSE 8080
USER nonroot:nonroot

ENTRYPOINT ["/app"]
