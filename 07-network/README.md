# Networks

- view interfaces and IP addresses
```
ip addr
```
- run nginx on the default bridge network
```
docker container run -d --name websrv nginx
```
- look at the interfaces, IP addresses and bridges
```
ip addr
bridge link
```
- try to ping websrv, it will fail
```
docker container run -it busybox ping websrv
```
- remove the container websrv
```
docker container rm -f websrv
```
- create a new network "mynet"
```
docker network create mynet
```
- start nginx on the new network
```
docker container run -d --name websrv --network mynet nginx
```
- look at the interfaces, IP addresses and bridges
```
ip addr
bridge link
```
- ping the websrv container, it should succeed
```
docker container run -it --network mynet busybox ping websrv
```
- remove the websrv container and the network
```
docker container rm -f websrv
docker network rm mynet
```
