# Custom Image

- build and tag the image, list images to verify
```
docker image build -t myapp .
docker image ls
```
- run the image
```
docker run myapp
```
- run the image with a different environment variable setting
```
docker run -e VEHICLE=Lexus myapp
```
