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
