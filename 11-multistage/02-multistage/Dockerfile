FROM ubuntu AS build
RUN apt-get update
RUN apt-get install -y gcc libc6-dev
WORKDIR /hello
COPY hello.c .
RUN gcc -o hello hello.c

FROM ubuntu
WORKDIR /hello
COPY --from=build /hello/hello .
ENTRYPOINT ["/hello/hello"]
