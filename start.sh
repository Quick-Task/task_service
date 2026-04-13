#!/bin/bash

echo " Esperando SQL Server..."

# esperar a que el puerto esté listo
until nc -z sqlserver 1433; do
  sleep 2
done

echo "SQL Server listo"

# crear y migrar
bundle exec rails db:create || true
bundle exec rails db:migrate

# gRPC (si aplica)
bundle exec ruby grpc/task_server.rb &

# levantar server
bundle exec rails s -b 0.0.0.0