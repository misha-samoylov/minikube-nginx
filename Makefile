start:
	minikube start

stop:
	minikube stop

delete:
	minikube delete --all

install-plugins:
# Включаем Registry для локального Docker registry
	minikube addons enable registry
# Включаем Ingress для маршрутизации HTTP-трафика
	minikube addons enable ingress

add-hosts:
# Добавляем в /etc/hosts
	echo "$(minikube ip) my-app.local" | sudo tee -a /etc/hosts

dashboard:
	minikube dashboard --url

ip:
	minikube ip

run:
	kubectl apply -f ./deployment.yml
	kubectl apply -f ./service.yml
	kubectl apply -f ./ingress.yml

del:
	kubectl delete -f ./deployment.yml
	kubectl delete -f ./service.yml
	kubectl delete -f ./ingress.yml

list-replicasets:
	kubectl get replicasets

list-pods:
	kubectl get pods -o wide

list-ingress:
	kubectl get ingresses

list-services:
	kubectl get services -o wide

list-endpoints:
	kubectl get endpoints -o wide

shell:
	kubectl run --rm -it --image amouat/network-utils test bash
