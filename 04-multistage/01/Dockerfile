FROM ubuntu
RUN apt-get update
RUN apt-get install -y gcc
WORKDIR /hello
COPY hello.c .
RUN gcc -o hello hello.c
ENTRYPOINT ["/hello/hello"]
