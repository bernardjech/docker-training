FROM alpine AS build
RUN apk add --no-cache build-base
WORKDIR /hello
COPY hello.c .
RUN gcc -o hello hello.c

FROM alpine
WORKDIR /hello
COPY --from=build /hello/hello .
ENTRYPOINT ["/hello/hello"]
