CREATE DATABASE MiniProject;

DROP DATABASE IF EXISTS MiniProject;

USE MiniProject;

CREATE TABLE `Category` (
    `category_id` INT AUTO_INCREMENT PRIMARY KEY,
    `category_name` VARCHAR(100) NOT NULL,
    `description` VARCHAR(255)
);

CREATE TABLE `Book` (
    `book_id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `title` VARCHAR(150) NOT NULL,
    `status` INT DEFAULT 1,
    `publish_date` DATE,
    `price` DECIMAL(12, 2),
    `category_id` INT,
    FOREIGN KEY (`category_id`) REFERENCES `Category` (`category_id`)
);

CREATE TABLE `BookOrder` (
    `order_id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `customer_name` VARCHAR(100) NOT NULL,
    `book_id` INT,
    `order_date` DATE DEFAULT(CURRENT_DATE),
    `delivery_date` DATE,
    FOREIGN KEY (`book_id`) REFERENCES `Book` (`book_id`)
);

ALTER TABLE `Book` ADD COLUMN `author_name` VARCHAR(100) NOT NULL;

ALTER TABLE `BookOrder`
MODIFY COLUMN `customer_name` VARCHAR(200) NOT NULL;

ALTER TABLE `BookOrder`
ADD CONSTRAINT check_delivery_date CHECK (delivery_date >= order_date);

INSERT INTO
    `Category` (
        `category_id`,
        `category_name`,
        `description`
    )
VALUES (
        1,
        "IT & Tech",
        "Sách Lập Trình"
    ),
    (
        2,
        "Business",
        "Sách Kinh Doanh"
    ),
    (3, "Novel", "Tiểu Thuyết");

INSERT INTO
    `Book` (
        `book_id`,
        `title`,
        `status`,
        `publish_date`,
        `price`,
        `category_id`,
        `author_name`
    )
VALUES (
        1,
        "Clean Code",
        1,
        "2020-05-10",
        500000,
        1,
        "Robert C. Martin"
    ),
    (
        2,
        "Đắc Nhân Tâm",
        0,
        "2018-08-20",
        150000,
        2,
        "DaleCarnegie"
    ),
    (
        3,
        "JavaScript Nâng Cao",
        1,
        "2023-01-15",
        350000,
        1,
        "Kyle Simpson"
    ),
    (
        4,
        "Nhà Giả Kim",
        0,
        "2015-11-25",
        120000,
        3,
        "Paulo Coelho"
    );

INSERT INTO
    `BookOrder` (
        `order_id`,
        `customer_name`,
        `book_id`,
        `order_date`,
        `delivery_date`
    )
VALUES (
        101,
        "Nguyen Hai Nam",
        1,
        "2025-01-10",
        "2025-01-15"
    ),
    (
        102,
        "Tran Bao Ngoc",
        3,
        "2025-02-05",
        "2025-02-10"
    ),
    (
        103,
        "Le Hoang Yen",
        4,
        "2025-03-12",
        NULL
    );

UPDATE `Book`
SET
    `price` = `price` + 50000
WHERE
    category_id = (
        SELECT category_id
        FROM `Category`
        WHERE
            category_name = "IT & Tech"
    );

UPDATE `BookOrder`
SET
    `delivery_date` = "2025-12-31"
WHERE
    `delivery_date` IS NULL;

DELETE FROM `BookOrder` WHERE `order_date` < "2025-02-01";

SELECT
    `title`,
    `author_name`,
    CASE
        WHEN `status` = 1 THEN "Còn hàng"
        ELSE "Hết hàng"
    END AS `status_name`
FROM `Book`;

SELECT
    UPPER(`title`) AS `title_upper`,
    YEAR(CURDATE()) - YEAR(`publish_date`) AS `years_since_publish`
FROM `Book`;

SELECT b.`title`, b.`price`, c.`category_name`
FROM `Book` b
    INNER JOIN `Category` c ON b.`category_id` = c.`category_id`;

SELECT `title`, `price` FROM `Book` ORDER BY `price` DESC LIMIT 2;

SELECT c.`category_name`, COUNT(*) AS `book_count`
FROM `Book` b
    INNER JOIN `Category` c ON b.`category_id` = c.`category_id`
GROUP BY
    c.`category_name`
HAVING
    COUNT(*) >= 2;

SELECT `title`, `price`
FROM `Book`
WHERE
    `price` > (
        SELECT AVG(`price`)
        FROM `Book`
    );

SELECT `title`, `author_name`
FROM `Book`
WHERE
    `book_id` IN (
        SELECT DISTINCT
            `book_id`
        FROM `BookOrder`
    );

SELECT `title`, `price`, `category_id`
FROM `Book` b1
WHERE
    `price` = (
        SELECT MAX(`price`)
        FROM `Book` b2
        WHERE
            b2.`category_id` = b1.`category_id`
    );