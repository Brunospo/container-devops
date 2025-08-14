# Comandos docker

## Imagens

### Build

```cmd
docker build -t [nome_do_container]:[version] .
````

### Listar imagens

```cmd
docker images
````

### Remover imagens

```cmd
docker image rm -f [imagem]
````

## Redes

### Listar redes

```cmd
docker network ls
````

### Conectar um container existente a uma rede

```cmd
docker network connect [id_network] [id_container]
````

### Inspecionar uma rede

```cmd
docker network inspect [id_network]
````

## Containers

### Inspecionar

```cmd
docker container inspect [id_container]
````

### Acessar um container

```cmd
docker exec -it [id_container] bash
````

## Volumes

### Criar um volume

```cmd
docker volume create [nome_do_volume]
````

### Inspecionar um volume

```cmd
docker volume inspect [nome_do_volume]
````

## Docker compose

### sobe os containers e, se necessário, constrói as imagens

```cmd
docker compose up [-d]
````

### só constrói as imagens dos serviços definidos no docker-compose.yaml, **Não roda os containers**

```cmd
docker compose build
````

### Forçar o rebuild da imagem antes de subir os containers — útil quando você alterou o código ou dependências

```cmd
docker compose up --build [-d]
````

### Verificar o log dos containers juntos

```cmd
docker compose logs
````

### Parar os containers

```cmd
docker compose down
````
