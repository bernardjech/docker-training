FROM ubuntu
RUN apt-get update
RUN apt-get install -y python3
COPY app.py /opt/app.py
ENV VEHICLE=Porsche
ENTRYPOINT ["python3", "/opt/app.py"]
