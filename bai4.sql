-- giải pháp 1
SELECT *
FROM Orders
WHERE reason = 'KHACH_HUY'
   OR reason = 'QUAN_DONG_CUA'
   OR reason = 'KHONG_CO_TAI_XE'
   OR reason = 'BOM_HANG';	
   
-- giải pháp 2 ( em đánh giá là tốt nhất)
SELECT *
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

/*
So sánh 
1 code sạch : OR dài , khó đọc 
			IN ngắn rõ ràng
2 Mở rộng : OR viết rất dài
			IN chỉ cần thêm vào list alter
3 Hiệu năng: ngang nhau
*/
/*
Nếu hệ thống mạng chập chờn gửi xuống một mảng rỗng mà vẫn build SQL Sẽ gây lỗi cú pháp SQL (syntax error)

em sẽ xử lí theo cách Không gọi SQL luôn để tránh lỗi 
*/