# Exercise

- pull the image hello-world
```
docker image pull hello-world
```
- list images
```
docker image ls
```
- run the image hello-world
```
docker container run hello-world
```
- run the image nginx
```
docker container run --name webserver nginx
```
- open a second terminal and list containers in it
```
docker container ls
```
- list all containers (including terminated containers)
```
docker container ls -a
```
- remove the hello-world container (use the correct ID)
```
docker container rm e51a5767a5d6
```
- try to remove the nginx container named webserver
```
docker container rm webserver
```
- try to remove the nginx image
```
docker image rm nginx:latest
```
- in the first terminal stop nginx using Ctrl-C
- remove the container
```
docker container rm webserver
```
- remove both images
```
docker image rm nginx
docker image rm hello-world
```
