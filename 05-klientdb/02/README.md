# Two-container Demo using docker compose

This is a simple demo of a two-container application using docker compose

* Build the requisite image:
```
docker compose build
```

* Start the kldbhost service / container:
```
docker compose up kldbhost
```

* Run the client application:
```
docker compose run --rm klientapp
```

* Exec psql in the kldbhost container:
```
docker compose exec -it kldbhost psql -U postgres -d klientdb
```

* Insert data into the prepazka table:
```
insert into prepazka(prepazka) values(3);
insert into prepazka(prepazka) values(5);
insert into prepazka(prepazka) values(1);
```

* Shutdown:
```
docker compose down
```
