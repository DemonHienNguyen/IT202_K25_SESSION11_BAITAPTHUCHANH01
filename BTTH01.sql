DROP DATABASE IF EXISTS `Session11`;

CREATE DATABASE `Session11`;

USE `Session11`;

CREATE TABLE `person`(
	`ID` INT PRIMARY KEY AUTO_INCREMENT,
    `First_Name` VARCHAR(255) NOT NULL,
    `Last_Name` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(100) UNIQUE 
);

DELIMITER //
CREATE PROCEDURE insert_person(ID_in INT, FirstNameIn VARCHAR(255), LastNameIn VARCHAR(255), EmailIn VARCHAR(100))
	BEGIN 
		INSERT INTO `person`
        VALUES 
			(ID_in, FirstNameIn, LastNameIn, EmailIn);
	END //

DELIMITER ;

CALL insert_person(1, 'Lê', 'Hoàng', 'hoangle@gmai;.com');

