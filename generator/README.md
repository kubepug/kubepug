# Deprecated Generator

This generator fetches the last stable version of Kubernetes API package, and 
generates a deprecations database based on this API markers.

This program is heavily based on (almost a copy) of https://github.com/kubernetes/code-generator/tree/master/cmd/prerelease-lifecycle-gen

It outputs today a json containing an array of deprecated items (this structure should be documented soon).

The idea is that this json can be consumed either by a status page, or by Kubepug in a much smaller and faster way than
the whole swagger.json file

## Running

From the checkout root, build the generator and run it in a fresh Go module.
Set `VERSION` to select the Kubernetes API release. It defaults to `latest`.

```sh
work=$(mktemp -d)
go build -o "$work/generator" ./generator
mkdir "$work/data"
(
  cd "$work/data" &&
  go mod init generator &&
  go get "k8s.io/api/...@${VERSION:-latest}" &&
  "$work/generator" k8s.io/api/...
) > results.json
```

## Generating your own data

To generate your own data with Docker, run these commands from the `generator/` directory.

```sh
docker build -t generator .
docker run generator > data.json
```

To select a specific Kubernetes API release, set `VERSION` when running the image.

```sh
docker run --rm -e VERSION=v0.32.3 generator > data.json
```

The generated data can then be passed to Kubepug via argument:
```
kubepug --database=/your/location/of/data.json ....
```
