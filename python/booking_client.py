<<<<<<< HEAD
"""Little Lemon client: interactive booking and event monitoring."""
import argparse
import os
import time
from getpass import getpass


def connect():
    import mysql.connector
    password = os.getenv('DB_PASSWORD')
    return mysql.connector.connect(host=os.getenv('DB_HOST','127.0.0.1'),
        port=int(os.getenv('DB_PORT','3306')), user=os.getenv('DB_USER','root'),
        password=password if password is not None else getpass('MySQL password: '),
        database='LittleLemonDB')


def call(connection, name, *args):
    rows = []
    try:
        with connection.cursor() as cursor:
            cursor.callproc(name, args)
            for result in cursor.stored_results():
                rows.extend(result.fetchall())
        connection.commit()
        return rows
    except Exception:
        connection.rollback()
        raise


def watch(connection, interval=2):
    # Replay audit records, then react to new changes; restart from zero if restarted.
    last = 0
    while True:
        with connection.cursor() as cursor:
            cursor.execute('SELECT AuditID, BookingID, ActionType, OldDate, NewDate FROM BookingAudit WHERE AuditID > %s ORDER BY AuditID', (last,))
            for event in cursor.fetchall():
                print('Booking changed:', event, flush=True)
                last = event[0]
        connection.commit()
        time.sleep(interval)


def main():
    parser=argparse.ArgumentParser()
    sub=parser.add_subparsers(dest='action', required=True)
    sub.add_parser('max'); sub.add_parser('watch')
    for name in ('check','book','add','update','cancel'):
        p=sub.add_parser(name)
        if name in ('add','update','cancel'): p.add_argument('id',type=int)
        if name=='add': p.add_argument('customer',type=int)
        if name in ('check','book','add','update'): p.add_argument('date')
        if name in ('check','book','add'): p.add_argument('table',type=int)
        if name=='book': p.add_argument('customer',type=int)
    a=parser.parse_args(); conn=connect()
    try:
        if a.action=='watch': watch(conn); return
        commands={'max':('GetMaxQuantity',[]),'check':('ManageBooking',['date','table']),
          'book':('AddValidBooking',['date','table','customer']), 'add':('AddBooking',['id','customer','date','table']),
          'update':('UpdateBooking',['id','date']),'cancel':('CancelBooking',['id'])}
        name,fields=commands[a.action]
        for row in call(conn,name,*(getattr(a,f) for f in fields)): print(*row)
    except KeyboardInterrupt: pass
    finally: conn.close()

if __name__=='__main__': main()
=======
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
>>>>>>> a12a955fbb05ade8dda977c475a0ec7043b66501
