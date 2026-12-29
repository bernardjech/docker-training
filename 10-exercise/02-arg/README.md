# Custom Image with build arguments

- build and tag the image, list images to verify
```
docker image build -t myapp:02 .
docker image ls
```
- run the image
```
docker run myapp:02
```
- build the image again with different build arguments
```
docker build --build-arg appuser=joe -t myapp:02 .
```
- run the new image to verify appuser changed
```
docker run myapp:02
```
