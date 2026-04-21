SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;

/*
GROUP BY hotel_id có nghĩa là:
gom nhiều dòng thành một dòng duy nhất 
--> sai ở room_name vì trong khách sạn có nhiều phòng nên room_name ko xác định cho 1 phòng duy nhất đó 

Vi phạm quy tắc : Mỗi cột trong SELECT phải hoặc được GROUP BY, hoặc là aggregate

sách sửa đúng 


*/
SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;