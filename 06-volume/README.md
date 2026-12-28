# Volumes

- this creates the volume "myvol" and copies the content of the directory `/etc` into it
```
docker run -v myvol:/etc ubuntu
```
- you should now see the newly created volume "myvol"
```
docker volume ls
```
- run the image "busybox" with the volume "myvol" mounted as `/myvol`
```
docker run -it -v myvol:/myvol busybox
```
- while running busybox, modify `/myvol/legal`, and exit from busybox
```
cd /myvol
ls
vi legal
exit
```
- run ubuntu and view the modified file
```
docker run -v myvol:/myvol ubuntu cat /myvol/legal
```
