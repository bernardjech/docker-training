CREATE TABLE person (
    person_id serial PRIMARY KEY,
    nickname TEXT NOT NULL,
    start_time TIMESTAMP NOT NULL,
    stop_time TIMESTAMP NOT NULL
);
