FROM ubuntu
ARG appuser=appuser
RUN useradd $appuser
RUN apt-get update
RUN apt-get install -y python3
COPY app.py /opt/app.py
USER $appuser
ENTRYPOINT ["python3", "/opt/app.py"]
CMD ["Porsche"]
