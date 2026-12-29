#!/usr/bin/env python3

import os
import psycopg2
import sys
from datetime import datetime


def main():
    nickname = input("Enter nickname: ")
    input("Press ENTER to record the start time...")
    start_timestamp = datetime.now()
    print(f"Start time recorded: {start_timestamp}")
    input("Press ENTER to record the stop time...")
    stop_timestamp = datetime.now()
    print(f"Stop time recorded: {stop_timestamp}")

    try:
        connection = psycopg2.connect(
            host=os.environ["POSTGRES_HOST"],
            database=os.environ["POSTGRES_DB"],
            user="postgres",
            password=os.environ["POSTGRES_PASSWORD"]
        )

        cursor = connection.cursor()

        cursor.execute(
            """
            INSERT INTO person (nickname, start_time, stop_time)
            VALUES (%s, %s, %s);
            """,
            (nickname, start_timestamp, stop_timestamp)
        )

        connection.commit()

        print("Record successfully inserted!")

    except psycopg2.Error as error:
        print(f"Database error: {error}")
        sys.exit(1)

    finally:
        if 'cursor' in locals():
            cursor.close()

        if 'connection' in locals():
            connection.close()


if __name__ == "__main__":
    main()
