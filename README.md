# minikube-nginx

minikube-nginx - sample k8s cluster with blank html page.

## Build and run

### Prepare Docker image

1. `cd docker`
2. `make run`

### Run clusters

1. `cd ..`
2. `make start`
3. `make install-plugins`
4. `make run`
5. `make add-hosts`
6. Open web-page `http://my-app.local/`

## Stop clusters

1. `make del`
2. `make stop`

## Remove clusters

1. `make delete`

## Dependencies

* Docker
* kubectl
* minikube

# Tested on

* Ubuntu 24.04.3 LTS