run:
# Настраиваем Docker environment для работы с Minikube
	eval $(minikube docker-env)

# Теперь все docker build будут создавать образы внутри Minikube
	docker build -t my-app:latest .

# В манифестах используем imagePullPolicy: Never
# чтобы Kubernetes не пытался скачать образ из registry