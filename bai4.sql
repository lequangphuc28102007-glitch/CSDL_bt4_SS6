-- hướng tiếp cận 1
SELECT hotel_id
FROM Orders
GROUP BY hotel_id
HAVING 
    COUNT(CASE WHEN status = 'COMPLETED' THEN 1 END) >= 50
    AND AVG(CASE WHEN status = 'COMPLETED' THEN total_price END) > 3000000; 

-- Vấn đề:
-- DB phải:
-- Load toàn bộ bảng Orders (có thể hàng chục triệu dòng)
-- Nhóm tất cả theo hotel_id
-- Tính toán COUNT + AVG trên dữ liệu đã nhóm
-- Cuối cùng mới loại bỏ dữ liệu không cần

-- hướng tiếp cận 2 
SELECT hotel_id
FROM Orders
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;
-- tối ưu hơn vì 
-- Giảm dataset từ đầu (data pruning)
-- Có thể tận dụng index