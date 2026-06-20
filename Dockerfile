FROM golang:1.26.3-trixie AS build

WORKDIR /build
COPY . .
RUN go build -trimpath -ldflags="-s -w" -o example-go-scratch-container .

FROM scratch

COPY --from=build /build/example-go-scratch-container /example-go-scratch-container
ENTRYPOINT [ "/example-go-scratch-container" ]
