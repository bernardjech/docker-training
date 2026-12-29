FROM ubuntu
ARG appuser=appuser
RUN apt-get update
RUN apt-get install -y python3
RUN useradd $appuser
USER $appuser
COPY app.py /opt/app.py
ENV VEHICLE=Porsche
ENTRYPOINT ["python3", "/opt/app.py"]
