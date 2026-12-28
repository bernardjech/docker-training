# Exercise

- run nginx attached, then stop it using Ctrl-C
```
docker container run nginx
```
- run a command in the nginx image
```
docker container run nginx ls
```
- now you should see two stopped containers, why two?
```
docker container ls -a
```
- run nginx detached, examine the logs
```
docker container run -d --name nginx nginx
docker container logs nginx
```
- stop the running container, start it again, restart it
```
docker container stop nginx
docker container ls -a
docker container start nginx
```
- inspect the running container
```
docker container inspect nginx
```
- execute bash in the running container
```
docker container exec -it nginx bash
```
- move around, look at things, then exit from the shell
```
exit
```
- stop the running container
```
docker container stop nginx
```
- prune the system and verify
```
docker system prune --all --volumes
docker system df
```
