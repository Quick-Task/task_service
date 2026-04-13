# Task Service

## Descripción

Servicio encargado de la creación y consulta de tareas.

## Tecnologías utilizadas

-   Ruby on Rails
-   SQL Server
-   gRPC

## Arquitectura

Este servicio forma parte de una arquitectura de microservicios. Se
comunica con otros servicios mediante HTTP (REST) y gRPC según el caso,
y se encuentra desacoplado del resto de componentes.

## Despliegue

### Requisitos

-   Docker instalado
-   Red Docker creada:

``` bash
docker network create micro_net
```

### Construcción de la imagen

``` bash
docker build -t task_service .
```

### Ejecución del contenedor

``` bash
docker run -d --name task_service --network micro_net -p 3001:3000 -p 50052:50052 task_service
```

## Endpoints

-   POST /tasks
-   GET /tasks

## Ejemplos de uso

``` bash
curl -X POST http://localhost:4001/tasks -H "Content-Type: application/json" -d '{"title":"Test","description":"Demo","user_id":1}'
```

## Flujo dentro del sistema

Valida la existencia del usuario mediante gRPC antes de crear una tarea.
