# Custom Image

- build and tag the image, list images to verify
```
docker image build -t myapp:01 .
docker image ls
```
- run the image
```
docker run myapp:01
```
- run the image with a different environment variable setting
```
docker run -e VEHICLE=Lexus myapp:01
```
- build the image again without caching
```
docker image build --no-cache -t myapp:01 .
```
