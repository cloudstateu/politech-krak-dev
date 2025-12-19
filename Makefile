init:
	terraform init

plan:
	terraform fmt && terraform plan

apply:
	terraform fmt && terraform apply -auto-approve

acr-credentials:
	az acr credential show -g rg-politech-krak-dev -n acrpolitechkrakdevweu001.azurecr.io

docker-login:
	docker login acrpolitechkrakdevweu001.azurecr.io

build-and-push:
	cd src && docker build -t hello-go . && docker tag hello-go acrpolitechkrakdevweu001.azurecr.io/hello-go && docker push acrpolitechkrakdevweu001.azurecr.io/hello-go && cd ..

az-acr-show-tags:
	az acr repository list -g rg-politech-krak-dev -n acrpolitechkrakdevweu001 && az acr repository show-tags -g rg-politech-krak-dev -n acrpolitechkrakdevweu001 --repository hello-go
