/*
	WHERE room_id NOT IN (SELECT room_id FROM Bookings)
	Nếu trong bảng Bookings có bất kỳ bản ghi nào có room_id = NULL, thì tập hợp con sẽ chứa giá trị NULL
	Theo logic ba giá trị của SQL (TRUE, FALSE, UNKNOWN):
	Mọi phép so sánh x NOT IN (… , NULL) sẽ trở thành UNKNOWN
	Kết quả là toàn bộ điều kiện WHERE không trả về TRUE cho bất kỳ dòng nào  truy vấn trả về 0 kết quả
    
    Giải pháp:
    loại bỏ null:
	WHERE room_id NOT IN (
	SELECT room_id 
	FROM Bookings 
	WHERE room_id IS NOT NULL
	)
	
    Dùng LEFT JOIN + IS NULL:
	Lấy tất cả phòng từ Rooms
	LEFT JOIN với Bookings
	Giữ lại những phòng mà không có bản ghi khớp (Bookings.room_id IS NULL)
    
    mã hoàn chỉnh
	SELECT r.room_id, r.room_name
	FROM Rooms r
	LEFT JOIN Bookings b 
	ON r.room_id = b.room_id
	WHERE b.room_id IS NULL;

*/