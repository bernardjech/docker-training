# Multistage Build

This shows a multistage build using ubuntu.

- build the image
```
docker image build -t hello:2 .
```
- list images to see its size
```
docker image ls
```
- run the image
```
docker run hello:2
```
