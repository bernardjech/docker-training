# Multi-container Demo

This is a simple demo of three cooperating containers.

- Create the dbnet network
```
docker network create dbnet
```
- Start the PostgreSQL database container:
```
docker run -d --network dbnet --name dbhost \
  -e POSTGRES_PASSWORD=pgpwd987 -e POSTGRES_DB=persondb \
  -v ./db/init.sql:/docker-entrypoint-initdb.d/init.sql \
  -v dbvol:/var/lib/postgresql/data \
  postgres:16
```
- Verify the database container is running:
```
docker container logs dbhost
```
- Build the PHP webserver
```
docker build -t phpsrv web
```
- Start the webserver
```
docker run --network dbnet -p 80:8080 \
  -v ./web/index.php:/var/www/html/index.php \
  phpsrv
```
- Open the [PHP webpage](http://localhost/index.php)
- Build the race application
```
docker build -t race app
```
- Start the race app a few times and watch the webpage change
```
docker run --network dbnet -it race
```
