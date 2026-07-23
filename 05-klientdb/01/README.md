# Two-container Demo

This is a simple demo of two containers - database and a client application.

* Create the dbnet network
```
docker network create dbnet
```

* Start the PostgreSQL database container:
```
docker run -d --network dbnet --name kldbhost \
  -e POSTGRES_PASSWORD=kldbpwd -e POSTGRES_DB=klientdb \
  -v ./db/init.sql:/docker-entrypoint-initdb.d/init.sql \
  -v dbvol:/var/lib/postgresql/data \
  postgres:16
```

* Verify the container is running:
```
docker container logs kldbhost
```

* Build the client application:
```
docker build -t klientapp app
```

* Run the client application:
```
docker run --rm --network dbnet -e DB_HOST=kldbhost -e DB_NAME=klientdb \
  -e DB_USER=postgres -e DB_PASSWORD=kldbpwd klientapp
```

* Exec psql in the kldbhost container:
```
docker exec -it kldbhost psql -U postgres -d klientdb
```

* Insert data into the prepazka table:
```
insert into prepazka(prepazka) values(3);
insert into prepazka(prepazka) values(5);
insert into prepazka(prepazka) values(1);
```
