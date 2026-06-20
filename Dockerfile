FROM golang:1.26.3-trixie

WORKDIR /build
COPY . .
RUN go build -trimpath -ldflags="-s -w" -o example-go-scratch-container .
ENTRYPOINT [ "/build/example-go-scratch-container" ]
