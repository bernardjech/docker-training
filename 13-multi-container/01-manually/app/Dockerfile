FROM python:3.12
WORKDIR /app
RUN pip install --no-cache-dir psycopg2-binary
COPY race.py /app/race.py
CMD ["python", "race.py"]
