CREATE DATABASE IF NOT EXISTS session_11_baithuchanh1;
USE session_11_baithuchanh1;

DROP TABLE IF EXISTS person;

CREATE TABLE person (
    id INT PRIMARY KEY,
    last_name VARCHAR(50),
    first_name VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO person (id, last_name, first_name, email) VALUES
(1, 'Nguyen', 'An', 'an@gmail.com'),
(2, 'Tran', 'Binh', 'binh@gmail.com'),
(3, 'Le', 'Chi', 'chi@gmail.com'),
(4, 'Pham', 'Dung', 'dung@gmail.com'),
(5, 'Hoang', 'Em', 'em@gmail.com');

DELIMITER //
CREATE PROCEDURE get_all_person()
BEGIN
    SELECT * FROM person;
END
// DELIMITER ;

DELIMITER //

CREATE PROCEDURE insert_person(
    IN p_id INT,
    IN p_last_name VARCHAR(50),
    IN p_first_name VARCHAR(50),
    IN p_email VARCHAR(100)
)
BEGIN
    INSERT INTO person(id, last_name, first_name, email)
    VALUES (p_id, p_last_name, p_first_name, p_email);
END 
// DELIMITER ;

CALL insert_person(10, 'Le', 'Hoang', 'hoangle@gmail.com');

CALL get_all_person();