BEGIN;

INSERT INTO Employees
(First_Name, Last_Name, Phone, Password_Hash, Role, Is_Active)
VALUES
('Иван', 'Петров', '+7 (901) 234-56-01', 'hash_001', 'Admin', TRUE),
('Алексей', 'Смирнов', '+7 (902) 345-67-02', 'hash_002', 'Manager', TRUE),
('Дмитрий', 'Иванов', '+7 (903) 456-78-03', 'hash_003', 'Manager', TRUE),
('Сергей', 'Кузнецов', '+7 (904) 567-89-04', 'hash_004', 'Manager', TRUE),
('Андрей', 'Попов', '+7 (905) 678-90-05', 'hash_005', 'Manager', TRUE),
('Максим', 'Соколов', '+7 (906) 789-01-06', 'hash_006', 'Manager', TRUE),
('Егор', 'Лебедев', '+7 (908) 123-45-07', 'hash_007', 'Manager', TRUE),
('Никита', 'Козлов', '+7 (909) 234-56-08', 'hash_008', 'Manager', TRUE),
('Павел', 'Новиков', '+7 (910) 345-67-09', 'hash_009', 'Manager', TRUE),
('Артём', 'Морозов', '+7 (911) 456-78-10', 'hash_010', 'Manager', TRUE),
('Роман', 'Волков', '+7 (912) 567-89-11', 'hash_011', 'Manager', TRUE),
('Илья', 'Зайцев', '+7 (913) 678-90-12', 'hash_012', 'Manager', TRUE),
('Кирилл', 'Павлов', '+7 (914) 789-01-13', 'hash_013', 'Manager', TRUE),
('Михаил', 'Семёнов', '+7 (915) 123-45-14', 'hash_014', 'Manager', TRUE),
('Денис', 'Голубев', '+7 (916) 234-56-15', 'hash_015', 'Manager', TRUE),
('Владимир', 'Виноградов', '+7 (917) 345-67-16', 'hash_016', 'Manager', TRUE),
('Олег', 'Богданов', '+7 (918) 456-78-17', 'hash_017', 'Manager', TRUE),
('Антон', 'Воробьёв', '+7 (919) 567-89-18', 'hash_018', 'Manager', TRUE),
('Тимур', 'Фёдоров', '+7 (920) 678-90-19', 'hash_019', 'Manager', TRUE),
('Виктор', 'Михайлов', '+7 (921) 789-01-20', 'hash_020', 'Manager', TRUE);

INSERT INTO Customers
(First_Name, Last_Name, Phone, Password_Hash, Phone_Verified, Registration_Date, Is_Active)
VALUES
('Александр', 'Орлов', '+7 (922) 123-45-01', 'pass_001', TRUE, '2026-01-10', TRUE),
('Мария', 'Васильева', '+7 (923) 234-56-02', 'pass_002', TRUE, '2026-01-12', TRUE),
('Екатерина', 'Морозова', '+7 (924) 345-67-03', 'pass_003', TRUE, '2026-01-15', TRUE),
('Даниил', 'Павлов', '+7 (925) 456-78-04', 'pass_004', TRUE, '2026-01-18', TRUE),
('Анастасия', 'Соколова', '+7 (926) 567-89-05', 'pass_005', TRUE, '2026-01-20', TRUE),
('Михаил', 'Козлов', '+7 (927) 678-90-06', 'pass_006', TRUE, '2026-01-22', TRUE),
('Полина', 'Новикова', '+7 (928) 789-01-07', 'pass_007', TRUE, '2026-01-25', TRUE),
('Артём', 'Фёдоров', '+7 (929) 123-45-08', 'pass_008', TRUE, '2026-02-01', TRUE),
('Виктория', 'Зайцева', '+7 (930) 234-56-09', 'pass_009', TRUE, '2026-02-03', TRUE),
('Кирилл', 'Волков', '+7 (931) 345-67-10', 'pass_010', TRUE, '2026-02-05', TRUE),
('Дарья', 'Петрова', '+7 (932) 456-78-11', 'pass_011', TRUE, '2026-02-08', TRUE),
('Роман', 'Семёнов', '+7 (933) 567-89-12', 'pass_012', TRUE, '2026-02-10', TRUE),
('София', 'Кузнецова', '+7 (934) 678-90-13', 'pass_013', TRUE, '2026-02-12', TRUE),
('Илья', 'Попов', '+7 (935) 789-01-14', 'pass_014', TRUE, '2026-02-15', TRUE),
('Алина', 'Михайлова', '+7 (936) 123-45-15', 'pass_015', TRUE, '2026-02-18', TRUE),
('Егор', 'Богданов', '+7 (937) 234-56-16', 'pass_016', TRUE, '2026-02-20', TRUE),
('Ксения', 'Виноградова', '+7 (938) 345-67-17', 'pass_017', TRUE, '2026-02-22', TRUE),
('Тимур', 'Голубев', '+7 (939) 456-78-18', 'pass_018', TRUE, '2026-02-25', TRUE),
('Валерия', 'Андреева', '+7 (940) 567-89-19', 'pass_019', TRUE, '2026-03-01', TRUE),
('Никита', 'Сергеев', '+7 (941) 678-90-20', 'pass_020', TRUE, '2026-03-05', TRUE);

INSERT INTO Games (Title, Platform, Price, Release_Date, Cover_URL, Is_Active)
SELECT
    g.Title,
    p.Platform,
    CASE
        WHEN p.Platform = 'Steam' THEN g.Steam_Price
        ELSE g.PS_Price
    END,
    g.Release_Date,
    NULL,
    TRUE
FROM (VALUES
    (1, 'Grand Theft Auto V', 999.00, 1499.00, DATE '2013-09-17'),
    (2, 'Red Dead Redemption 2', 1499.00, 2499.00, DATE '2018-10-26'),
    (3, 'God of War', 1499.00, 2499.00, DATE '2018-04-20'),
    (4, 'God of War Ragnarök', 2499.00, 3499.00, DATE '2022-11-09'),
    (5, 'The Last of Us Part I', 2499.00, 3499.00, DATE '2022-09-02'),
    (6, 'The Last of Us Part II Remastered', 2499.00, 3499.00, DATE '2024-01-19'),
    (7, 'Resident Evil 4', 1999.00, 2999.00, DATE '2023-03-24'),
    (8, 'Resident Evil Requiem', 3499.00, 3999.00, DATE '2026-02-27'),
    (9, 'Resident Evil Village', 1499.00, 2499.00, DATE '2021-05-07'),
    (10, 'Resident Evil 7: Biohazard', 999.00, 1499.00, DATE '2017-01-24'),
    (11, 'Black Myth: Wukong', 2999.00, 3499.00, DATE '2024-08-20'),
    (12, 'Marvel''s Spider-Man Remastered', 1999.00, 2999.00, DATE '2018-09-07'),
    (13, 'Marvel''s Spider-Man 2', 2999.00, 3999.00, DATE '2023-10-20'),
    (14, 'Marvel''s Spider-Man: Miles Morales', 1499.00, 1999.00, DATE '2020-11-12'),
    (15, 'Silent Hill 2', 2499.00, 3499.00, DATE '2024-10-08'),
    (16, 'Silent Hill f', 2999.00, 3499.00, DATE '2025-09-25'),
    (17, 'Pragmata', 2999.00, 3499.00, DATE '2026-04-17'),
    (18, 'Tomb Raider (2013)', 499.00, 999.00, DATE '2013-03-05'),
    (19, 'Rise of the Tomb Raider', 999.00, 1499.00, DATE '2015-11-10'),
    (20, 'Shadow of the Tomb Raider', 999.00, 1499.00, DATE '2018-09-14')
) AS g(Sort_No, Title, Steam_Price, PS_Price, Release_Date)
CROSS JOIN (
    VALUES ('Steam'), ('PlayStation')
) AS p(Platform)
-- Фиксируем номера игр для CSV, транзакции и каталога.
ORDER BY g.Sort_No, CASE WHEN p.Platform = 'Steam' THEN 1 ELSE 2 END;

INSERT INTO Genres (Genre_Name)
VALUES
('Action'),
('Adventure'),
('Action-adventure'),
('RPG'),
('Open World'),
('Shooter'),
('Survival Horror'),
('Psychological Horror'),
('Horror'),
('Stealth'),
('Fantasy'),
('Science Fiction'),
('Soulslike'),
('Puzzle'),
('Platformer'),
('Hack and Slash'),
('Third-Person Shooter'),
('Western'),
('Post-apocalyptic'),
('Historical Fiction');

INSERT INTO Game_Genres (Game_ID, Genre_ID)
SELECT g.Game_ID, ge.Genre_ID
FROM (VALUES
    ('Grand Theft Auto V', 'Action'),
    ('Grand Theft Auto V', 'Open World'),
    ('Grand Theft Auto V', 'Crime'),

    ('Red Dead Redemption 2', 'Action-adventure'),
    ('Red Dead Redemption 2', 'Open World'),
    ('Red Dead Redemption 2', 'Western'),

    ('God of War', 'Action-adventure'),
    ('God of War', 'Fantasy'),
    ('God of War', 'Hack and Slash'),

    ('God of War Ragnarök', 'Action-adventure'),
    ('God of War Ragnarök', 'Fantasy'),
    ('God of War Ragnarök', 'Hack and Slash'),

    ('The Last of Us Part I', 'Action-adventure'),
    ('The Last of Us Part I', 'Survival Horror'),
    ('The Last of Us Part I', 'Post-apocalyptic'),

    ('The Last of Us Part II Remastered', 'Action-adventure'),
    ('The Last of Us Part II Remastered', 'Survival Horror'),
    ('The Last of Us Part II Remastered', 'Stealth'),

    ('Resident Evil 4', 'Action'),
    ('Resident Evil 4', 'Survival Horror'),
    ('Resident Evil 4', 'Shooter'),

    ('Resident Evil Requiem', 'Action'),
    ('Resident Evil Requiem', 'Survival Horror'),
    ('Resident Evil Requiem', 'Horror'),

    ('Resident Evil Village', 'Action'),
    ('Resident Evil Village', 'Survival Horror'),
    ('Resident Evil Village', 'Horror'),

    ('Resident Evil 7: Biohazard', 'Survival Horror'),
    ('Resident Evil 7: Biohazard', 'Psychological Horror'),
    ('Resident Evil 7: Biohazard', 'Horror'),

    ('Black Myth: Wukong', 'Action'),
    ('Black Myth: Wukong', 'RPG'),
    ('Black Myth: Wukong', 'Soulslike'),
    ('Black Myth: Wukong', 'Fantasy'),

    ('Marvel''s Spider-Man Remastered', 'Action'),
    ('Marvel''s Spider-Man Remastered', 'Adventure'),
    ('Marvel''s Spider-Man Remastered', 'Open World'),

    ('Marvel''s Spider-Man 2', 'Action'),
    ('Marvel''s Spider-Man 2', 'Adventure'),
    ('Marvel''s Spider-Man 2', 'Open World'),

    ('Marvel''s Spider-Man: Miles Morales', 'Action'),
    ('Marvel''s Spider-Man: Miles Morales', 'Adventure'),
    ('Marvel''s Spider-Man: Miles Morales', 'Open World'),

    ('Silent Hill 2', 'Psychological Horror'),
    ('Silent Hill 2', 'Survival Horror'),
    ('Silent Hill 2', 'Puzzle'),

    ('Silent Hill f', 'Psychological Horror'),
    ('Silent Hill f', 'Survival Horror'),
    ('Silent Hill f', 'Horror'),

    ('Pragmata', 'Science Fiction'),
    ('Pragmata', 'Action'),
    ('Pragmata', 'Adventure'),

    ('Tomb Raider (2013)', 'Action-adventure'),
    ('Tomb Raider (2013)', 'Shooter'),
    ('Tomb Raider (2013)', 'Puzzle'),

    ('Rise of the Tomb Raider', 'Action-adventure'),
    ('Rise of the Tomb Raider', 'Adventure'),
    ('Rise of the Tomb Raider', 'Puzzle'),

    ('Shadow of the Tomb Raider', 'Action-adventure'),
    ('Shadow of the Tomb Raider', 'Adventure'),
    ('Shadow of the Tomb Raider', 'Stealth')
) AS m(Title, Genre_Name)
JOIN Games g ON g.Title = m.Title
JOIN Genres ge ON ge.Genre_Name = m.Genre_Name;

WITH order_data AS (
    SELECT * FROM (VALUES
        ('+7 (922) 123-45-01', '+7 (903) 456-78-03', TIMESTAMP '2026-03-10 14:25:00', 'Выполнен'),
        ('+7 (923) 234-56-02', '+7 (901) 234-56-01', TIMESTAMP '2026-03-11 09:15:00', 'Оплачен'),
        ('+7 (924) 345-67-03', '+7 (905) 678-90-05', TIMESTAMP '2026-03-11 18:40:00', 'Ожидает оплаты'),
        ('+7 (925) 456-78-04', '+7 (902) 345-67-02', TIMESTAMP '2026-03-12 12:10:00', 'Выполнен'),
        ('+7 (926) 567-89-05', '+7 (904) 567-89-04', TIMESTAMP '2026-03-12 16:30:00', 'Отменён'),
        ('+7 (927) 678-90-06', '+7 (906) 789-01-06', TIMESTAMP '2026-03-13 11:05:00', 'Оплачен'),
        ('+7 (928) 789-01-07', '+7 (908) 123-45-07', TIMESTAMP '2026-03-13 19:20:00', 'Выполнен'),
        ('+7 (929) 123-45-08', '+7 (909) 234-56-08', TIMESTAMP '2026-03-14 10:45:00', 'Ожидает оплаты'),
        ('+7 (930) 234-56-09', '+7 (910) 345-67-09', TIMESTAMP '2026-03-14 15:55:00', 'Выполнен'),
        ('+7 (931) 345-67-10', '+7 (911) 456-78-10', TIMESTAMP '2026-03-15 13:35:00', 'Оплачен'),
        ('+7 (932) 456-78-11', '+7 (912) 567-89-11', TIMESTAMP '2026-03-15 20:10:00', 'Выполнен'),
        ('+7 (933) 567-89-12', '+7 (913) 678-90-12', TIMESTAMP '2026-03-16 08:50:00', 'Отменён'),
        ('+7 (934) 678-90-13', '+7 (914) 789-01-13', TIMESTAMP '2026-03-16 17:25:00', 'Ожидает оплаты'),
        ('+7 (935) 789-01-14', '+7 (915) 123-45-14', TIMESTAMP '2026-03-17 12:45:00', 'Выполнен'),
        ('+7 (936) 123-45-15', '+7 (916) 234-56-15', TIMESTAMP '2026-03-17 19:05:00', 'Оплачен'),
        ('+7 (937) 234-56-16', '+7 (917) 345-67-16', TIMESTAMP '2026-03-18 10:20:00', 'Выполнен'),
        ('+7 (938) 345-67-17', '+7 (918) 456-78-17', TIMESTAMP '2026-03-18 16:15:00', 'Ожидает оплаты'),
        ('+7 (939) 456-78-18', '+7 (919) 567-89-18', TIMESTAMP '2026-03-19 11:30:00', 'Выполнен'),
        ('+7 (940) 567-89-19', '+7 (920) 678-90-19', TIMESTAMP '2026-03-19 18:55:00', 'Оплачен'),
        ('+7 (941) 678-90-20', '+7 (921) 789-01-20', TIMESTAMP '2026-03-20 14:05:00', 'Выполнен')
    ) AS t(Customer_Phone, Employee_Phone, Created_At, Status)
),
item_data AS (
    SELECT * FROM (VALUES
        ('+7 (922) 123-45-01', 'Grand Theft Auto V', 'Steam', 1),
        ('+7 (922) 123-45-01', 'Red Dead Redemption 2', 'Steam', 1),
        ('+7 (923) 234-56-02', 'God of War Ragnarök', 'Steam', 1),
        ('+7 (924) 345-67-03', 'Resident Evil 4', 'Steam', 1),
        ('+7 (924) 345-67-03', 'Resident Evil Village', 'PlayStation', 1),
        ('+7 (925) 456-78-04', 'The Last of Us Part I', 'PlayStation', 1),
        ('+7 (926) 567-89-05', 'Silent Hill 2', 'PlayStation', 1),
        ('+7 (927) 678-90-06', 'Marvel''s Spider-Man 2', 'PlayStation', 1),
        ('+7 (928) 789-01-07', 'Resident Evil 7: Biohazard', 'Steam', 2),
        ('+7 (929) 123-45-08', 'Black Myth: Wukong', 'Steam', 1),
        ('+7 (930) 234-56-09', 'Tomb Raider (2013)', 'Steam', 1),
        ('+7 (930) 234-56-09', 'Rise of the Tomb Raider', 'Steam', 1),
        ('+7 (931) 345-67-10', 'God of War', 'PlayStation', 1),
        ('+7 (932) 456-78-11', 'The Last of Us Part II Remastered', 'PlayStation', 1),
        ('+7 (933) 567-89-12', 'Pragmata', 'PlayStation', 1),
        ('+7 (934) 678-90-13', 'Marvel''s Spider-Man Remastered', 'Steam', 1),
        ('+7 (934) 678-90-13', 'Marvel''s Spider-Man: Miles Morales', 'Steam', 1),
        ('+7 (935) 789-01-14', 'Resident Evil Requiem', 'Steam', 1),
        ('+7 (936) 123-45-15', 'Silent Hill f', 'Steam', 1),
        ('+7 (937) 234-56-16', 'Shadow of the Tomb Raider', 'Steam', 1),
        ('+7 (938) 345-67-17', 'Red Dead Redemption 2', 'Steam', 1),
        ('+7 (939) 456-78-18', 'Grand Theft Auto V', 'PlayStation', 2),
        ('+7 (940) 567-89-19', 'God of War Ragnarök', 'PlayStation', 1),
        ('+7 (940) 567-89-19', 'Resident Evil 4', 'PlayStation', 1),
        ('+7 (941) 678-90-20', 'Tomb Raider (2013)', 'Steam', 1),
        ('+7 (941) 678-90-20', 'Rise of the Tomb Raider', 'Steam', 1),
        ('+7 (941) 678-90-20', 'Shadow of the Tomb Raider', 'Steam', 1)
    ) AS t(Customer_Phone, Game_Title, Platform, Quantity)
)
INSERT INTO Orders (Customer_ID, Employee_ID, Created_At, Status, Total_Amount)
SELECT
    c.Customer_ID,
    e.Employee_ID,
    o.Created_At,
    o.Status,
    SUM(g.Price * i.Quantity)
FROM order_data o
JOIN Customers c ON c.Phone = o.Customer_Phone
JOIN Employees e ON e.Phone = o.Employee_Phone
JOIN item_data i ON i.Customer_Phone = o.Customer_Phone
JOIN Games g ON g.Title = i.Game_Title AND g.Platform = i.Platform
GROUP BY c.Customer_ID, e.Employee_ID, o.Created_At, o.Status
ORDER BY o.Created_At, c.Customer_ID;

INSERT INTO Order_Items (Order_ID, Game_ID, Quantity, Unit_Price)
SELECT
    o.Order_ID,
    g.Game_ID,
    i.Quantity,
    g.Price
FROM (VALUES
    ('+7 (922) 123-45-01', 'Grand Theft Auto V', 'Steam', 1, TIMESTAMP '2026-03-10 14:25:00'),
    ('+7 (922) 123-45-01', 'Red Dead Redemption 2', 'Steam', 1, TIMESTAMP '2026-03-10 14:25:00'),
    ('+7 (923) 234-56-02', 'God of War Ragnarök', 'Steam', 1, TIMESTAMP '2026-03-11 09:15:00'),
    ('+7 (924) 345-67-03', 'Resident Evil 4', 'Steam', 1, TIMESTAMP '2026-03-11 18:40:00'),
    ('+7 (924) 345-67-03', 'Resident Evil Village', 'PlayStation', 1, TIMESTAMP '2026-03-11 18:40:00'),
    ('+7 (925) 456-78-04', 'The Last of Us Part I', 'PlayStation', 1, TIMESTAMP '2026-03-12 12:10:00'),
    ('+7 (926) 567-89-05', 'Silent Hill 2', 'PlayStation', 1, TIMESTAMP '2026-03-12 16:30:00'),
    ('+7 (927) 678-90-06', 'Marvel''s Spider-Man 2', 'PlayStation', 1, TIMESTAMP '2026-03-13 11:05:00'),
    ('+7 (928) 789-01-07', 'Resident Evil 7: Biohazard', 'Steam', 2, TIMESTAMP '2026-03-13 19:20:00'),
    ('+7 (929) 123-45-08', 'Black Myth: Wukong', 'Steam', 1, TIMESTAMP '2026-03-14 10:45:00'),
    ('+7 (930) 234-56-09', 'Tomb Raider (2013)', 'Steam', 1, TIMESTAMP '2026-03-14 15:55:00'),
    ('+7 (930) 234-56-09', 'Rise of the Tomb Raider', 'Steam', 1, TIMESTAMP '2026-03-14 15:55:00'),
    ('+7 (931) 345-67-10', 'God of War', 'PlayStation', 1, TIMESTAMP '2026-03-15 13:35:00'),
    ('+7 (932) 456-78-11', 'The Last of Us Part II Remastered', 'PlayStation', 1, TIMESTAMP '2026-03-15 20:10:00'),
    ('+7 (933) 567-89-12', 'Pragmata', 'PlayStation', 1, TIMESTAMP '2026-03-16 08:50:00'),
    ('+7 (934) 678-90-13', 'Marvel''s Spider-Man Remastered', 'Steam', 1, TIMESTAMP '2026-03-16 17:25:00'),
    ('+7 (934) 678-90-13', 'Marvel''s Spider-Man: Miles Morales', 'Steam', 1, TIMESTAMP '2026-03-16 17:25:00'),
    ('+7 (935) 789-01-14', 'Resident Evil Requiem', 'Steam', 1, TIMESTAMP '2026-03-17 12:45:00'),
    ('+7 (936) 123-45-15', 'Silent Hill f', 'Steam', 1, TIMESTAMP '2026-03-17 19:05:00'),
    ('+7 (937) 234-56-16', 'Shadow of the Tomb Raider', 'Steam', 1, TIMESTAMP '2026-03-18 10:20:00'),
    ('+7 (938) 345-67-17', 'Red Dead Redemption 2', 'Steam', 1, TIMESTAMP '2026-03-18 16:15:00'),
    ('+7 (939) 456-78-18', 'Grand Theft Auto V', 'PlayStation', 2, TIMESTAMP '2026-03-19 11:30:00'),
    ('+7 (940) 567-89-19', 'God of War Ragnarök', 'PlayStation', 1, TIMESTAMP '2026-03-19 18:55:00'),
    ('+7 (940) 567-89-19', 'Resident Evil 4', 'PlayStation', 1, TIMESTAMP '2026-03-19 18:55:00'),
    ('+7 (941) 678-90-20', 'Tomb Raider (2013)', 'Steam', 1, TIMESTAMP '2026-03-20 14:05:00'),
    ('+7 (941) 678-90-20', 'Rise of the Tomb Raider', 'Steam', 1, TIMESTAMP '2026-03-20 14:05:00'),
    ('+7 (941) 678-90-20', 'Shadow of the Tomb Raider', 'Steam', 1, TIMESTAMP '2026-03-20 14:05:00')
) AS i(Customer_Phone, Game_Title, Platform, Quantity, Created_At)
JOIN Customers c ON c.Phone = i.Customer_Phone
JOIN Orders o ON o.Customer_ID = c.Customer_ID AND o.Created_At = i.Created_At
JOIN Games g ON g.Title = i.Game_Title AND g.Platform = i.Platform
ORDER BY o.Order_ID, g.Game_ID DESC;

INSERT INTO Payments (Order_ID, Amount, Payment_Date, Status, Payment_Method)
SELECT
    Order_ID,
    Total_Amount,
    Created_At + INTERVAL '10 minutes',
    CASE
        WHEN Status IN ('Выполнен', 'Оплачен') THEN 'Успешно'
        WHEN Status = 'Отменён' THEN 'Неудачно'
        ELSE 'Ожидает оплаты'
    END,
    'Банковская карта'
FROM Orders ORDER BY Order_ID;

INSERT INTO Suppliers (Company_Name, Phone, Country)
VALUES
('Digital Games Supply', '+7-800-100-00-01', 'Russia'),
('GameKey Market', '+7-800-100-00-02', 'Russia'),
('Global Game Store', '+7-800-100-00-03', 'Russia'),
('Steam Key Distribution', '+7-800-100-00-04', 'Russia'),
('PlayStation Digital', '+7-800-100-00-05', 'Russia'),
('Game World Ltd', '+44-20-7000-0001', 'United Kingdom'),
('Digital Entertainment', '+44-20-7000-0002', 'United Kingdom'),
('Key Masters', '+49-30-1000-0001', 'Germany'),
('Game Planet GmbH', '+49-30-1000-0002', 'Germany'),
('Next Level Games', '+33-1-4000-0001', 'France'),
('Virtual Games SAS', '+33-1-4000-0002', 'France'),
('Gaming Solutions', '+1-202-555-0101', 'USA'),
('Digital Keys Inc', '+1-202-555-0102', 'USA'),
('Game Power', '+1-202-555-0103', 'USA'),
('Asia Game Supply', '+81-3-1000-0001', 'Japan'),
('Tokyo Digital Store', '+81-3-1000-0002', 'Japan'),
('Korea Game Trade', '+82-2-1000-0001', 'South Korea'),
('Nordic Game Supply', '+358-9-1000-0001', 'Finland'),
('Euro Game Distribution', '+39-06-1000-0001', 'Italy'),
('Digital Keys Europe', '+34-91-1000-0001', 'Spain');

INSERT INTO Deliveries (Supplier_ID, Delivery_Date)
SELECT
    Supplier_ID,
    TIMESTAMP '2026-03-01 10:00:00' + (Supplier_ID - 1) * INTERVAL '1 day'
FROM Suppliers ORDER BY Supplier_ID;

WITH delivery_data AS (
    SELECT
        ROW_NUMBER() OVER (ORDER BY Delivery_ID) AS num,
        Delivery_ID
    FROM Deliveries
),
game_data AS (
    SELECT *
    FROM (VALUES
        (1,'Grand Theft Auto V','Steam',50),
        (2,'Red Dead Redemption 2','Steam',40),
        (3,'God of War','PlayStation',35),
        (4,'God of War Ragnarök','Steam',30),
        (5,'The Last of Us Part I','PlayStation',25),
        (6,'The Last of Us Part II Remastered','PlayStation',20),
        (7,'Resident Evil 4','Steam',45),
        (8,'Resident Evil Requiem','Steam',15),
        (9,'Resident Evil Village','PlayStation',35),
        (10,'Resident Evil 7: Biohazard','Steam',40),
        (11,'Black Myth: Wukong','Steam',20),
        (12,'Marvel''s Spider-Man Remastered','Steam',30),
        (13,'Marvel''s Spider-Man 2','PlayStation',25),
        (14,'Marvel''s Spider-Man: Miles Morales','Steam',35),
        (15,'Silent Hill 2','PlayStation',20),
        (16,'Silent Hill f','Steam',15),
        (17,'Pragmata','PlayStation',20),
        (18,'Tomb Raider (2013)','Steam',50),
        (19,'Rise of the Tomb Raider','Steam',40),
        (20,'Shadow of the Tomb Raider','PlayStation',30)
    ) AS v(num, Title, Platform, Quantity)
)
INSERT INTO Delivery_Items (Delivery_ID, Game_ID, Quantity)
SELECT d.Delivery_ID, g.Game_ID, v.Quantity
FROM game_data v
JOIN delivery_data d ON d.num = v.num
JOIN Games g ON g.Title = v.Title AND g.Platform = v.Platform
ORDER BY d.Delivery_ID;

-- Остаток до первой мартовской поставки. Это отдельные тестовые данные.
-- № 2 и 39 уже проданы без мартовской поставки на нужную платформу.
-- № 5, 14, 29 были в наличии, № 8 нужен для оплаченного заказа.
-- № 30, 34, 35, 37 заказывали до первой поставки этих версий.
WITH opening(game_id, quantity) AS (
    VALUES (2,2), (5,1), (8,1), (14,1), (29,1),
           (30,1), (34,1), (35,1), (37,1), (39,2)
),
stock AS (
    SELECT game_id, 'OPEN-' || game_id || '-' || n AS code,
           TIMESTAMP '2026-02-28' AS arrived
    FROM opening CROSS JOIN LATERAL generate_series(1, quantity) AS n
    UNION ALL
    SELECT i.game_id, 'DEL-' || i.delivery_item_id || '-' || n, d.delivery_date
    FROM delivery_items i JOIN deliveries d USING(delivery_id)
    CROSS JOIN LATERAL generate_series(1, i.quantity) AS n
),
numbered AS (
    SELECT *, row_number() OVER (PARTITION BY game_id ORDER BY arrived, code) AS seq
    FROM stock
),
issued AS (
    SELECT i.game_id, i.order_item_id,
           row_number() OVER (PARTITION BY i.game_id ORDER BY o.created_at, i.order_item_id, n) AS seq
    FROM order_items i JOIN orders o USING(order_id)
    CROSS JOIN LATERAL generate_series(1, i.quantity) AS n
    WHERE o.status = 'Выполнен'
      AND EXISTS (SELECT 1 FROM payments p WHERE p.order_id = o.order_id
                  AND p.status = 'Успешно' AND p.amount = o.total_amount)
)
-- Каждой выданной копии соответствует один из поступивших ключей.
INSERT INTO game_keys(game_id, order_item_id, key_value, status)
SELECT k.game_id, i.order_item_id, 'HSTORE-TEST-' || k.code,
       CASE WHEN i.order_item_id IS NULL THEN 'Доступен' ELSE 'Продан' END
FROM numbered k LEFT JOIN issued i USING(game_id, seq)
ORDER BY k.game_id, k.seq;

INSERT INTO Discounts (Discount_Name, Discount_Percent, Promo_Code, Is_Used)
VALUES
('Новогодняя скидка', 10, 'NEWYEAR10', FALSE),
('Весенняя скидка', 15, 'SPRING15', FALSE),
('Летняя скидка', 20, 'SUMMER20', TRUE),
('Осенняя скидка', 10, 'AUTUMN10', FALSE),
('Скидка для новичков', 5, 'WELCOME5', FALSE),
('Скидка на ужасы', 15, 'HORROR15', FALSE),
('Скидка на приключения', 10, 'ADVENTURE10', FALSE),
('Скидка на экшены', 20, 'ACTION20', FALSE),
('Скидка выходного дня', 12, 'WEEKEND12', FALSE),
('Большая распродажа', 30, 'SALE30', TRUE),
('Скидка постоянным клиентам', 10, 'LOYAL10', FALSE),
('Скидка на RPG', 15, 'RPG15', FALSE),
('Скидка на Steam', 8, 'STEAM8', FALSE),
('Скидка на PlayStation', 8, 'PS8', TRUE),
('Специальное предложение', 25, 'SPECIAL25', FALSE),
('Скидка на классику', 10, 'CLASSIC10', FALSE),
('Скидка на новинки', 5, 'NEWGAMES5', FALSE),
('Ночная распродажа', 18, 'NIGHT18', FALSE),
('Скидка недели', 12, 'WEEK12', FALSE),
('Финальная распродажа', 35, 'FINAL35', FALSE);

INSERT INTO Game_Discounts (Game_ID, Discount_ID)
SELECT g.Game_ID, d.Discount_ID
FROM (VALUES
    ('Grand Theft Auto V', 'Steam', 'Большая распродажа'),
    ('Red Dead Redemption 2', 'Steam', 'Скидка на классику'),
    ('God of War', 'PlayStation', 'Скидка выходного дня'),
    ('God of War Ragnarök', 'Steam', 'Специальное предложение'),
    ('The Last of Us Part I', 'PlayStation', 'Весенняя скидка'),
    ('The Last of Us Part II Remastered', 'PlayStation', 'Ночная распродажа'),
    ('Resident Evil 4', 'Steam', 'Скидка для новичков'),
    ('Resident Evil Requiem', 'Steam', 'Финальная распродажа'),
    ('Resident Evil Village', 'Steam', 'Скидка на Steam'),
    ('Resident Evil 7: Biohazard', 'Steam', 'Новогодняя скидка'),
    ('Black Myth: Wukong', 'Steam', 'Скидка на новинки'),
    ('Marvel''s Spider-Man Remastered', 'Steam', 'Летняя скидка'),
    ('Marvel''s Spider-Man 2', 'PlayStation', 'Скидка на приключения'),
    ('Marvel''s Spider-Man: Miles Morales', 'Steam', 'Скидка постоянным клиентам'),
    ('Resident Evil 4', 'PlayStation', 'Скидка на экшены'),
    ('Silent Hill f', 'Steam', 'Скидка на ужасы'),
    ('Pragmata', 'PlayStation', 'Осенняя скидка'),
    ('Black Myth: Wukong', 'Steam', 'Скидка на RPG'),
    ('Rise of the Tomb Raider', 'PlayStation', 'Скидка на PlayStation'),
    ('Shadow of the Tomb Raider', 'PlayStation', 'Скидка недели')
) AS v(Title, Platform, Discount_Name)
JOIN Games g ON g.Title = v.Title AND g.Platform = v.Platform
JOIN Discounts d ON d.Discount_Name = v.Discount_Name;

INSERT INTO Game_Price_History (Game_ID, Price, Changed_At)
SELECT g.Game_ID, v.Price, v.Changed_At
FROM (VALUES
    ('Grand Theft Auto V', 'Steam', 1499.00, '2026-02-01 10:00:00'::TIMESTAMP),
    ('Red Dead Redemption 2', 'Steam', 1799.00, '2026-02-05 12:00:00'::TIMESTAMP),
    ('God of War', 'PlayStation', 2999.00, '2026-02-10 14:00:00'::TIMESTAMP),
    ('God of War Ragnarök', 'Steam', 3199.00, '2026-02-15 16:00:00'::TIMESTAMP),
    ('The Last of Us Part I', 'PlayStation', 2799.00, '2026-02-20 11:00:00'::TIMESTAMP),
    ('The Last of Us Part II Remastered', 'PlayStation', 3499.00, '2026-02-25 13:00:00'::TIMESTAMP),
    ('Resident Evil 4', 'Steam', 1799.00, '2026-03-01 15:00:00'::TIMESTAMP),
    ('Resident Evil Requiem', 'Steam', 4499.00, '2026-03-05 17:00:00'::TIMESTAMP),
    ('Resident Evil Village', 'PlayStation', 1999.00, '2026-03-10 10:30:00'::TIMESTAMP),
    ('Resident Evil 7: Biohazard', 'Steam', 999.00, '2026-03-15 12:30:00'::TIMESTAMP),
    ('Black Myth: Wukong', 'Steam', 3299.00, '2026-03-20 14:30:00'::TIMESTAMP),
    ('Marvel''s Spider-Man Remastered', 'Steam', 2199.00, '2026-03-25 16:30:00'::TIMESTAMP),
    ('Marvel''s Spider-Man 2', 'PlayStation', 3999.00, '2026-04-01 11:00:00'::TIMESTAMP),
    ('Marvel''s Spider-Man: Miles Morales', 'Steam', 1399.00, '2026-04-05 13:00:00'::TIMESTAMP),
    ('Silent Hill 2', 'PlayStation', 3199.00, '2026-04-10 15:00:00'::TIMESTAMP),
    ('Silent Hill f', 'Steam', 3499.00, '2026-04-15 17:00:00'::TIMESTAMP),
    ('Pragmata', 'PlayStation', 4499.00, '2026-04-20 10:00:00'::TIMESTAMP),
    ('Tomb Raider (2013)', 'Steam', 499.00, '2026-04-25 12:00:00'::TIMESTAMP),
    ('Rise of the Tomb Raider', 'Steam', 899.00, '2026-05-01 14:00:00'::TIMESTAMP),
    ('Shadow of the Tomb Raider', 'PlayStation', 1999.00, '2026-05-05 16:00:00'::TIMESTAMP)
) AS v(Title, Platform, Price, Changed_At)
JOIN Games g ON g.Title = v.Title AND g.Platform = v.Platform;

COMMIT;
