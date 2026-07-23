FROM ubuntu
RUN apt-get update && apt-get install -y libdbd-pg-perl
WORKDIR /app
COPY klient.pl .
CMD ["perl", "/app/klient.pl"]
