FROM golang:1.26.3-trixie AS build

WORKDIR /build
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o example-go-scratch-container .

FROM alpine:3.24.1

RUN apk add --no-cache tzdata
COPY --from=build /build/example-go-scratch-container /example-go-scratch-container
ENTRYPOINT [ "/example-go-scratch-container" ]
