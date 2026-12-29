# Multistage Build

This shows a basic single stage build.

- build the image
```
docker image build -t hello:1 .
```
- list images to see its size
```
docker image ls
```
- run the image
```
docker run hello:1
```
