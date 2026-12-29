FROM ubuntu
RUN apt-get update
RUN apt-get install -y gcc libc6-dev
WORKDIR /hello
COPY hello.c .
RUN gcc -o hello hello.c
ENTRYPOINT ["/hello/hello"]
