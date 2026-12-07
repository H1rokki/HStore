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
    ('Grand Theft Auto V', 999.00, 1499.00, DATE '2013-09-17'),
    ('Red Dead Redemption 2', 1499.00, 2499.00, DATE '2018-10-26'),
    ('God of War', 1499.00, 2499.00, DATE '2018-04-20'),
    ('God of War Ragnarök', 2499.00, 3499.00, DATE '2022-11-09'),
    ('The Last of Us Part I', 2499.00, 3499.00, DATE '2022-09-02'),
    ('The Last of Us Part II Remastered', 2499.00, 3499.00, DATE '2024-01-19'),
    ('Resident Evil 4', 1999.00, 2999.00, DATE '2023-03-24'),
    ('Resident Evil Requiem', 3499.00, 3999.00, DATE '2026-02-27'),
    ('Resident Evil Village', 1499.00, 2499.00, DATE '2021-05-07'),
    ('Resident Evil 7: Biohazard', 999.00, 1499.00, DATE '2017-01-24'),
    ('Black Myth: Wukong', 2999.00, 3499.00, DATE '2024-08-20'),
    ('Marvel''s Spider-Man Remastered', 1999.00, 2999.00, DATE '2018-09-07'),
    ('Marvel''s Spider-Man 2', 2999.00, 3999.00, DATE '2023-10-20'),
    ('Marvel''s Spider-Man: Miles Morales', 1499.00, 1999.00, DATE '2020-11-12'),
    ('Silent Hill 2', 2499.00, 3499.00, DATE '2024-10-08'),
    ('Silent Hill f', 2999.00, 3499.00, DATE '2025-09-25'),
    ('Pragmata', 2999.00, 3499.00, DATE '2026-04-17'),
    ('Tomb Raider (2013)', 499.00, 999.00, DATE '2013-03-05'),
    ('Rise of the Tomb Raider', 999.00, 1499.00, DATE '2015-11-10'),
    ('Shadow of the Tomb Raider', 999.00, 1499.00, DATE '2018-09-14')
) AS g(Title, Steam_Price, PS_Price, Release_Date)
CROSS JOIN (
    VALUES ('Steam'), ('PlayStation')
) AS p(Platform);

