USE LittleLemonDB;
-- Run on freshly initialized demo database. Expected output is in comments.
CALL GetMaxQuantity(); -- 5
CALL ManageBooking('2022-10-10',5); -- already booked
CALL ManageBooking('2099-12-10',4); -- available
CALL AddBooking(99001,1,'2099-12-10',4); -- added
CALL AddBooking(99002,1,'2099-12-10',4); -- rejected
CALL UpdateBooking(99001,'2099-12-17'); -- updated
SELECT * FROM Bookings WHERE BookingID=99001;
CALL CancelBooking(99001); -- cancelled
CALL AddValidBooking('2022-10-10',5,1); -- rolled back
SELECT * FROM BookingAudit WHERE BookingID=99001 ORDER BY AuditID;
