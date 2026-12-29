#!/bin/bash

# Prompt for nickname
read -r -p "Enter nickname: " nickname

# First confirmation
read -r -p "Press ENTER to record the start time..."

# Record start timestamp
start_timestamp=$(date '+%Y-%m-%d %H:%M:%S')

echo "Start time recorded: $start_timestamp"

# Second confirmation
read -r -p "Press ENTER to record the stop time..."

# Record stop timestamp
stop_timestamp=$(date '+%Y-%m-%d %H:%M:%S')

echo "Stop time recorded: $stop_timestamp"

# Insert record into PostgreSQL
psql -h $POSTGRES_HOST -U POSTGRESpostgres -d
-v ON_ERROR_STOP=1 \
     -v nickname="$nickname" \
     -v start_timestamp="$start_timestamp" \
     -v stop_timestamp="$stop_timestamp" \
     -c "
        INSERT INTO person (nickname, start_time, stop_time)
        VALUES (
            :'nickname',
            :'start_timestamp',
            :'stop_timestamp'
        );
     "

if [ $? -eq 0 ]; then
    echo "Record successfully inserted!"
else
    echo "Error inserting record into PostgreSQL."
    exit 1
fi
