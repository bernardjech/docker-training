# Custom Image

- build and tag the image, list images to verify
```
docker image build -t myapp:03 .
docker image ls
```
- run the image
```
docker run myapp:03
```
- run the image with a different command line parameter
```
docker run myapp:03 Lexus
```
