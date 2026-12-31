# Kubernetes Custom Resource Definition

## What is this?

An example of a custom Kubernetes controller that with HTTP router endpoint `/health`, by default `GET` method supports. But the HTTP method could be changed via Custom Resource Definition to enable/disable other HTTP method on endpoint `/health`.

## Development environment

### Golang

Ensure you got the Go version in `go.mod` or newer installed.

```sh
brew install go
go mod download
```

### Docker

Docker is required. You may download and install [the installation package](https://store.docker.com/editions/community/docker-ce-desktop-mac), or install it via [Homebrew Cask](https://brew.sh/).

```sh
brew cask install docker
```

### Kubernetes cluster

kubernetes is required. You may setup a K8s cluster by [docker-for-desktop](https://codefresh.io/kubernetes-tutorial/local-kubernetes-mac-minikube-vs-docker-desktop/) or [minikube](https://kubernetes.io/docs/tasks/tools/install-minikube/)

### Kubectl

kubectl is required. You could install [kubectl](https://kubernetes.io/docs/tasks/tools/install-kubectl/), or install it via [Homebrew](https://brew.sh/).

```sh
brew install kubernetes-cli
```

### Helm

Helm is required. You may download and install [the binary releases](https://github.com/helm/helm/releases), or install it via [Homebrew](https://brew.sh/).

```sh
brew install helm
```

## Deploy container and helm chart

1. Build the image, and make it available to your cluster (for example `kind load docker-image k8s-crd-example:latest`, or push it to a registry and set `image.repository`)

```sh
docker build -t k8s-crd-example:latest .
```

2. Install the chart

```sh
helm install health charts/go
```

3. Show information

```sh
helm list
kubectl get all
```

4. Expose the application on `localhost:8888`

```sh
kubectl port-forward service/health-go 8888:80
```

## Test CRD behavior

1. Apply CRD deployment

```sh
kubectl apply -f patch/deploy.yaml
```

2. Test default CRD behavior (GET enabled; PUT disabled)

```sh
curl -XGET -i 'localhost:8888/health'
curl -XPUT -i 'localhost:8888/health'
```

3. Enable PUT method

```sh
kubectl replace -f patch/put-on.yaml
```

4. Test CRD behavior (GET and enabled)

```sh
curl -XGET -i 'localhost:8888/health'
curl -XPUT -i 'localhost:8888/health'
```

5. Disable PUT method

```sh
kubectl replace -f patch/put-off.yaml
```

6. Test CRD behavior (GET enabled; PUT disabled)

```sh
curl -XGET -i 'localhost:8888/health'
curl -XPUT -i 'localhost:8888/health'
```

7. You could try other HTTP method on/off behavior with `patch/xxx-on.yaml` or `patch/xxx-off.yaml`

## Clean k8s enviroment

```sh
helm uninstall health
```
