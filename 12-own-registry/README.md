# Custom Image Registry

## Run a local registry and push an image into it

- run the registry image
```
docker run -d -p 5000:5000 --name registry registry:3
```
- pull the ubuntu image
```
docker pull ubuntu
```
- tag the ubuntu image
```
docker tag ubuntu localhost:5000/myubuntu
```
- push the image to the local registry
```
docker push localhost:5000/myubuntu
```

## Examine the contents of the local registry

```
curl http://localhost:5000/v2/_catalog
curl http://localhost:5000/v2/myubuntu/tags/list
```
