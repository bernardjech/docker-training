# Multi-container Demo

This is a simple demo of three cooperating containers.

- Create the dbnet network
```
docker network create dbnet
```
- Start the PostgreSQL database container:
```
docker container run -d --network dbnet --name dbhost \
  -e POSTGRES_PASSWORD=pwd123 -e POSTGRES_DB=persondb \
  -v ./db/init.sql:/docker-entrypoint-initdb.d/init.sql \
  -v dbvol:/var/lib/postgresql/data \
  postgres:16
```
- Build the PHP webserver
```
docker image build -t phpsrv web
```
- Start the PHP webserver
```
docker container run -d --network dbnet -p 80:8080 --name phpsrv \
  -e POSTGRES_HOST=dbhost -e POSTGRES_PASSWORD=pwd123 -e POSTGRES_DB=persondb \
  -v ./web/index.php:/var/www/html/index.php \
  phpsrv
```
- Open the [PHP webpage](http://localhost/index.php)
- Build the race application
```
docker image build -t race app
```
- Start the race app a few times and watch the webpage change
```
docker container run --rm -it --network dbnet \
  -e POSTGRES_HOST=dbhost -e POSTGRES_PASSWORD=pwd123 -e POSTGRES_DB=persondb \
  race
```
