# Ports

## Container ports are accessible from other containers

- run nginx and name the container "nginx"
```
docker container run -d --name nginx nginx
```
- start a container from the "alpine/curl" image and instead of "curl" run "sleep 1h" in it
```
docker run -d --name my-app alpine/curl sleep 1h
```
- get the IP address of the nginx container
```
docker inspect nginx | grep IPAddress
```
- exec sh in the my-app container:
```
docker exec -it my-app sh
```
- run curl from inside the container to demonstrate that IP addresses of other containers are reachable
```
curl 172.17.0.2
```
- remove both containers
```
docker container rm -f my-app nginx
```

## Port publication

- run nginx and publish port 80 on host port 8080
```
docker container run -d -p 8080:80 --name nginx nginx
```
- determine the IP address of the host
```
ip addr
```
- run curl from your notebook
```
curl <adresa>:8080
```
- remove the container
```
docker container rm -f nginx
```

## Random port publication

- run nginx and publish port 80 on host port 8080
```
docker container run -d -P --name nginx nginx
```
- determine the IP address of the host
```
ip addr
```
- determine the port mapping
```
docker container ls
```
- run curl from your notebook
```
curl <adresa>:<port>
```
- remove the container
```
docker container rm -f nginx
```
