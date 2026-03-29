USE mydb;

-- Завдання 1: Витягуємо рік, місяць і число

SELECT 
    id, 
    date, 
    YEAR(date) AS order_year, 
    MONTH(date) AS order_month, 
    DAY(date) AS order_day
FROM orders;



-- Завдання 2: Додаємо один день до дати

SELECT 
    id, 
    date, 
    DATE_ADD(date, INTERVAL 1 DAY) AS date_plus_one_day
FROM orders;



-- Завдання 3: Відображаємо кількість секунд з початку відліку (timestamp)

SELECT 
    id, 
    date, 
    UNIX_TIMESTAMP(date) AS timestamp_seconds
FROM orders;



-- Завдання 4: Рахуємо кількість рядків у заданому діапазоні дат

SELECT 
    COUNT(*) AS orders_count
FROM orders
WHERE date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';



-- Завдання 5: Створюємо JSON-об'єкт

SELECT 
    id, 
    date, 
    JSON_OBJECT('id', id, 'date', date) AS json_data
FROM orders;