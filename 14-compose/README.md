# Multi-container Demo

This is a simple demo of three cooperating containers.

- Build all images
```
docker compose build
```
- Start services
```
docker compose up
```
- Open the [PHP webpage](http://localhost/index.php)
- Start the race app a few times and watch the webpage change
```
docker compose run --rm race
```
