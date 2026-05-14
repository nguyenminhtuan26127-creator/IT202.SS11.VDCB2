CREATE DATABASE ss11_bt2;
USE ss11_bt2;

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END //

DELIMITER ;

CALL AddInventory(10, -500);

-- việc sử dụng update sẽ dễ gây ra lỗi vì không có ràng buộc hay điều kiện nào cho tham số 
-- thay vào đó ta sử dụng câu lệnh rẽ nhánh if else để thực thi bài toán này

-- Xóa
DROP PROCEDURE AddInventory;

-- Viết lại mã mới 
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    IF 
		p_quantity < 0 THEN SELECT "ERROR" error_message;
	ELSE 
		UPDATE Inventory
		SET stock_quantity = stock_quantity + p_quantity
		WHERE item_id = p_item_id;
	END IF;
END //

DELIMITER ;