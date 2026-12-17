FROM cgr.dev/chainguard/go:latest AS build

WORKDIR /work
COPY main.go ./
COPY deprecations/ ./deprecations/
RUN go mod init github.com/kubepug/kubepug/generator && go mod tidy && go build -o /work/generator .

FROM cgr.dev/chainguard/go:latest

COPY --from=build /work/generator /usr/local/bin/generator
COPY build.sh /build.sh

WORKDIR /data
RUN go mod init generator
ENV VERSION=latest
ENTRYPOINT ["/bin/sh", "/build.sh"]
