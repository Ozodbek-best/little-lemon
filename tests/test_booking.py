"""Integration tests. Run on freshly initialized demo database only."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'python'))
from booking_client import connect, call

def main():
    c=connect()
    def check(name,args,expected):
        actual=call(c,name,*args)[0][0]
        assert actual==expected, (name,actual,expected)
        print('PASS',name,args,actual)
    try:
        check('GetMaxQuantity',(),5)
        check('ManageBooking',('2022-10-10',5),'Table 5 is already booked')
        check('ManageBooking',('2099-12-10',4),'Table 4 is available')
        check('AddBooking',(99001,1,'2099-12-10',4),'New booking added')
        check('AddBooking',(99002,1,'2099-12-10',4),'Table 4 is already booked - booking not added')
        check('AddBooking',(99002,999999,'2099-12-10',5),'Customer not found')
        check('UpdateBooking',(99001,'2099-12-17'),'Booking 99001 updated')
        check('CancelBooking',(99001,),'Booking 99001 cancelled')
        check('CancelBooking',(99001,),'Booking 99001 not found')
        check('AddValidBooking',('2022-10-10',5,1),'Table 5 is already booked - booking cancelled')
        with c.cursor() as cur:
            cur.execute('SELECT ActionType FROM BookingAudit WHERE BookingID=99001 ORDER BY AuditID DESC LIMIT 3')
            assert [r[0] for r in cur.fetchall()]==['DELETE','UPDATE','INSERT']
        print('PASS audit events')
    finally: c.close()
if __name__=='__main__': main()
