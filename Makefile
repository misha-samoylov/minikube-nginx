# Minikube

start:
	minikube start

stop:
	minikube stop

dashboard:
	minikube dashboard --url

ip:
	minikube ip

# Operations

run:
	kubectl apply -f ./nginx-deployment.yml
	kubectl apply -f ./nginx-service.yml

list-replicasets:
	kubectl get replicasets

list-pods:
	kubectl get pods -o wide

list-services:
	kubectl get services -o wide

list-endpoints:
	kubectl get endpoints -o wide

shell:
	kubectl run --rm -it --image amouat/network-utils test bash
