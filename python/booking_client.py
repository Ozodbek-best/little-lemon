"""Little Lemon booking client. Load sql/LittleLemonDB.sql first."""
import os
from getpass import getpass

import mysql.connector


def call(connection, name, *args):
    """Run a stored procedure, print its result and commit."""
    with connection.cursor() as cursor:
        cursor.callproc(name, args)
        for result in cursor.stored_results():
            print(f"{name}{args} -> {result.column_names[0]}: {result.fetchone()[0]}")
    connection.commit()


def main():
    password = os.getenv("DB_PASSWORD")
    if password is None:
        password = getpass("MySQL password: ")
    connection = mysql.connector.connect(
        host=os.getenv("DB_HOST", "127.0.0.1"),
        port=int(os.getenv("DB_PORT", "3306")),
        user=os.getenv("DB_USER", "root"),
        password=password,
        database="LittleLemonDB",
    )
    try:
        call(connection, "GetMaxQuantity")
        call(connection, "ManageBooking", "2022-10-10", 5)
        call(connection, "AddBooking", 99, 1, "2022-12-10", 4)
        call(connection, "UpdateBooking", 99, "2022-12-17")
        call(connection, "CancelBooking", 99)
    finally:
        connection.close()


if __name__ == "__main__":
    main()
