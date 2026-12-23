# HStore
Проект базы данных для HStore - цифровые продажи видеоигр и управление поставками

## Описание проекта

HStore - интернет-магазин цифровых видеоигр. Магазин занимается продажей цифровых ключей активации для PC (Steam, Epic Games) и PlayStation

Внутренний интерфейс предназначен для менеджера по продажам. Он находит игры, проверяет остатки и оформляет заказ на существующего покупателя.

Также система поддерживает учёт поставщиков, поступление новых цифровых ключей и проведение скидочных акций

## Сотрудник и его обязанности
Должность: Менеджер по продажам

Основные обязанности:
1. Просматривать каталог видеоигр
2. Проверять наличие цифровых ключей
3. Оформлять заказы покупателей
4. Контролировать статус оплаты
5. Следить за выполнением заказов
6. Контролировать выдачу цифровых ключей после оплаты

## Рабочий сценарий

1. Менеджер открывает каталог и находит игру по названию или номеру.
2. Уточняет платформу, проверяет доступность игры и количество ключей.
3. Выбирает покупателя из списка, отмечает одну или несколько игр и указывает количество копий.
4. Проверяет сумму и оформляет заказ. При ошибке исправляет данные без создания заказа.
5. Получает номер заказа, список позиций и итог. В Orders сохраняется заказ со статусом «Ожидает оплаты», в Order_Items - строка на каждую выбранную игру.

Регистрация и вход находятся за пределами этого сценария. Сотрудник уже известен. Оформление не резервирует и не выдаёт ключи. Для выдачи после оплаты нужно повторно проверить остаток.

## Правила работы базы данных
1. Каждый покупатель должен иметь уникальный номер телефона
2. Каждый сотрудник должен иметь уникальный номер телефона
3. Один покупатель может оформлять несколько заказов
4. Каждый заказ должен принадлежать одному покупателю
5. Заказ может содержать несколько игр
6. Проданный цифровой ключ нельзя продать повторно
7. Заказ нельзя выполнить без оплаты
8. Количество доступных ключей должно соответствовать реальному наличию
9. Каждая поставка должна быть связана с определённым поставщиком

## Вопрос для будущего отчёта
Какие видеоигры имеют наибольшее количество продаж за выбранный период и какую выручку они принесли магазину HStore?

## Структура базы данных

В таблицах перечислены ограничения SQL. Правила работы дополнительно описывают действия сотрудника и приложения. Вход, подтверждение телефона, отмена заказа и применение скидок в форму оформления не входят.


### 1. Employees - сотрудники

Хранит информацию о менеджерах и администраторах магазина

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Employee_ID | SERIAL | PRIMARY KEY | ID сотрудника |
| First_Name | VARCHAR(50) | NOT NULL | Имя |
| Last_Name | VARCHAR(50) | NOT NULL | Фамилия |
| Phone | VARCHAR(20) | UNIQUE, NOT NULL | Номер телефона |
| Password_Hash | VARCHAR(255) | NOT NULL | Хеш пароля |
| Role | VARCHAR(20) | NOT NULL, CHECK | Роль сотрудника |
| Is_Active | BOOLEAN | NOT NULL, DEFAULT TRUE | Активен ли сотрудник |

**Правила:**
- Номер телефона должен быть уникальным
- Роль сотрудника: Manager или Admin
- Уволенные сотрудники деактивируются, но не удаляются из базы данных


### 2. Customers - покупатели

Хранит информацию о покупателях и их аккаунтах

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Customer_ID | SERIAL | PRIMARY KEY | ID покупателя |
| First_Name | VARCHAR(50) | NOT NULL | Имя |
| Last_Name | VARCHAR(50) | NOT NULL | Фамилия |
| Phone | VARCHAR(20) | UNIQUE, NOT NULL | Номер телефона |
| Password_Hash | VARCHAR(255) | NOT NULL | Хеш пароля |
| Phone_Verified | BOOLEAN | NOT NULL, DEFAULT FALSE | Подтверждён ли номер |
| Registration_Date | DATE | NOT NULL, DEFAULT CURRENT_DATE | Дата регистрации |
| Is_Active | BOOLEAN | NOT NULL, DEFAULT TRUE | Активен ли аккаунт |

**Правила:**
- Номер телефона каждого покупателя должен быть уникальным
- При регистрации покупатель указывает имя, фамилию и номер телефона
- Новый номер телефона необходимо подтвердить
- Покупатель может изменять свои имя и фамилию
- Аккаунт можно временно деактивировать, не удаляя историю заказов


### 3. Games - игры

Хранит информацию об играх, доступных для продажи в магазине

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Game_ID | SERIAL | PRIMARY KEY | ID игры |
| Title | VARCHAR(150) | NOT NULL | Название игры и издание |
| Platform | VARCHAR(50) | NOT NULL | Платформа: Steam, Epic Games или PlayStation |
| Price | NUMERIC(10,2) | NOT NULL, CHECK (Price > 0) | Цена игры в рублях |
| Release_Date | DATE | NULL | Дата выхода игры |
| Cover_URL | VARCHAR(500) | NULL | Ссылка на обложку игры |
| Is_Active | BOOLEAN | NOT NULL, DEFAULT TRUE | Доступна ли игра в каталоге |

**Правила:**
- Одна и та же игра на разных платформах хранится как отдельная запись
- Название игры вместе с платформой должно быть уникальным
- Цена игры должна быть больше нуля
- Если дата выхода неизвестна, поле `Release_Date` может быть пустым
- Игра может иметь несколько жанров
- Игру можно скрыть из каталога, не удаляя её из базы данных
- Ограничение таблицы: UNIQUE (Title, Platform)


### 4. Genres - жанры

Хранит список жанров видеоигр

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Genre_ID | SERIAL | PRIMARY KEY | ID жанра |
| Genre_Name | VARCHAR(50) | UNIQUE, NOT NULL | Название жанра |

**Правила:**
- Название каждого жанра должно быть уникальным
- Один жанр может использоваться у нескольких игр


### 5. Game_Genres - связь игр и жанров

Связывает игры с их жанрами

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Game_ID | INT | Часть составного PRIMARY KEY, FOREIGN KEY | ID игры |
| Genre_ID | INT | Часть составного PRIMARY KEY, FOREIGN KEY | ID жанра |

**Правила:**
- `Game_ID` ссылается на `Games(Game_ID)`
- `Genre_ID` ссылается на `Genres(Genre_ID)`
- Одна игра может иметь несколько жанров
- Один жанр может относиться к нескольким играм
- Пара `Game_ID` и `Genre_ID` должна быть уникальной
- Составной первичный ключ: PRIMARY KEY (Game_ID, Genre_ID)


### 6. Orders - заказы

Хранит информацию о заказах покупателей

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Order_ID | SERIAL | PRIMARY KEY | ID заказа |
| Customer_ID | INT | NOT NULL, FOREIGN KEY | Покупатель |
| Employee_ID | INT | NULL, FOREIGN KEY | Ответственный сотрудник |
| Created_At | TIMESTAMP | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Дата и время создания |
| Status | VARCHAR(20) | NOT NULL, DEFAULT 'Ожидает оплаты' | Статус заказа |
| Total_Amount | NUMERIC(10,2) | NOT NULL, CHECK (Total_Amount >= 0) | Общая сумма заказа |

**Правила:**
- `Customer_ID` ссылается на `Customers(Customer_ID)`
- `Employee_ID` ссылается на `Employees(Employee_ID)`
- Заказ обязательно принадлежит одному покупателю
- Заказ может быть создан без ответственного сотрудника
- Один покупатель может иметь несколько заказов
- Статусы заказа: `Ожидает оплаты`, `Оплачен`, `Выполнен`, `Отменён`
- После оплаты система выдаёт игровые ключи, а статус меняется на `Выполнен`
- Отменять заказы может только администратор (экстренные случаи)
- Выданный ключ не возвращается в продажу.


### 7. Order_Items - состав заказа

Хранит информацию об играх, входящих в каждый заказ

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Order_Item_ID | SERIAL | PRIMARY KEY | ID позиции заказа |
| Order_ID | INT | NOT NULL, FOREIGN KEY | ID заказа |
| Game_ID | INT | NOT NULL, FOREIGN KEY | ID игры |
| Quantity | INT | NOT NULL, CHECK (Quantity > 0) | Количество копий игры |
| Unit_Price | NUMERIC(10,2) | NOT NULL, CHECK (Unit_Price > 0) | Цена одной копии на момент покупки |

**Правила:**
- `Order_ID` ссылается на `Orders(Order_ID)`
- `Game_ID` ссылается на `Games(Game_ID)`
- Один заказ может содержать несколько разных игр
- Количество копий одной игры указывается в поле `Quantity`
- Цена сохраняется на момент оформления заказа, даже если позже цена игры изменится
- Одна и та же игра не должна повторяться отдельными позициями в одном заказе


### 8. Payments - платежи

Хранит информацию обо всех попытках оплаты заказов

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Payment_ID | SERIAL | PRIMARY KEY | ID платежа |
| Order_ID | INT | NOT NULL, FOREIGN KEY | ID заказа |
| Amount | NUMERIC(10,2) | NOT NULL, CHECK (Amount > 0) | Сумма платежа |
| Payment_Date | TIMESTAMP | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Дата и время оплаты |
| Status | VARCHAR(30) | NOT NULL, CHECK | Статус платежа |
| Payment_Method | VARCHAR(30) | NOT NULL | Способ оплаты |

**Правила:**
- `Order_ID` ссылается на `Orders(Order_ID)`
- Один заказ может иметь несколько попыток оплаты
- Все попытки оплаты сохраняются, включая неудачные
- Способ оплаты - банковская карта
- Статусы платежа: `Успешно`, `Неудачно`, `Ожидает оплаты`


### 9. Game_Keys - игровые ключи

Хранит уникальные цифровые ключи для каждой игры

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Key_ID | SERIAL | PRIMARY KEY | ID ключа |
| Game_ID | INT | NOT NULL, FOREIGN KEY | ID игры |
| Order_Item_ID | INT | NULL, FOREIGN KEY | Позиция заказа, к которой привязан ключ |
| Key_Value | VARCHAR(255) | UNIQUE, NOT NULL | Цифровой ключ |
| Status | VARCHAR(20) | NOT NULL, DEFAULT 'Доступен' | Статус ключа |

**Правила:**
- `Game_ID` ссылается на `Games(Game_ID)`
- Составной внешний ключ `(Order_Item_ID, Game_ID)` ссылается на `Order_Items(Order_Item_ID, Game_ID)`. У проданного ключа позиция обязательна, у доступного она равна `NULL`
- Каждый ключ уникален и может быть продан только один раз
- Статусы ключа: `Доступен`, `Продан`
- Выдача ключа допускается только после успешной оплаты. Триггера автоматической выдачи нет.
- Выданный ключ не возвращается в продажу.


### 10. Suppliers - поставщики

Хранит информацию о поставщиках игровых ключей

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Supplier_ID | SERIAL | PRIMARY KEY | ID поставщика |
| Company_Name | VARCHAR(100) | NOT NULL | Название компании |
| Phone | VARCHAR(20) | NOT NULL | Контактный телефон |
| Country | VARCHAR(50) | NOT NULL | Страна поставщика |

**Правила:**
- У каждого поставщика должен быть указан номер телефона
- Один поставщик может осуществлять несколько поставок
- Информация о поставщиках сохраняется в базе данных


### 11. Deliveries - поставки

Хранит информацию о поставках игровых ключей

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Delivery_ID | SERIAL | PRIMARY KEY | ID поставки |
| Supplier_ID | INT | NOT NULL, FOREIGN KEY | ID поставщика |
| Delivery_Date | TIMESTAMP | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Дата и время поставки |

**Правила:**
- `Supplier_ID` ссылается на `Suppliers(Supplier_ID)`
- Каждая поставка должна быть связана с одним поставщиком
- Один поставщик может иметь несколько поставок


### 12. Delivery_Items - состав поставки

Хранит информацию об играх, поступивших в каждой поставке

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Delivery_Item_ID | SERIAL | PRIMARY KEY | ID позиции поставки |
| Delivery_ID | INT | NOT NULL, FOREIGN KEY | ID поставки |
| Game_ID | INT | NOT NULL, FOREIGN KEY | ID игры |
| Quantity | INT | NOT NULL, CHECK (Quantity > 0) | Количество полученных ключей |

**Правила:**
- `Delivery_ID` ссылается на `Deliveries(Delivery_ID)`
- `Game_ID` ссылается на `Games(Game_ID)`
- Одна поставка может содержать ключи для нескольких игр
- Количество полученных ключей должно быть больше нуля
- Каждый полученный ключ отдельно записывается в таблицу `Game_Keys`


### 13. Discounts - скидки

Хранит информацию о скидках и промокодах

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Discount_ID | SERIAL | PRIMARY KEY | ID скидки |
| Discount_Name | VARCHAR(100) | NOT NULL | Название скидки |
| Discount_Percent | NUMERIC(5,2) | NOT NULL, CHECK (Discount_Percent > 0 AND Discount_Percent <= 100) | Размер скидки в процентах |
| Promo_Code | VARCHAR(50) | UNIQUE, NOT NULL | Промокод |
| Is_Used | BOOLEAN | NOT NULL, DEFAULT FALSE | Использован ли промокод |

**Правила:**
- Каждый промокод должен быть уникальным
- Один промокод можно использовать только один раз
- Размер скидки должен быть больше 0 и не превышать 100%
- Скидки привязаны к играм. Применение промокода к конкретному заказу в этой версии не реализовано.
- Создавать и изменять скидки могут менеджер и администратор


### 14. Game_Discounts - связь игр и скидок

Связывает игры с доступными для них скидками

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Game_ID | INT | Часть составного PRIMARY KEY, FOREIGN KEY | ID игры |
| Discount_ID | INT | Часть составного PRIMARY KEY, FOREIGN KEY | ID скидки |

**Правила:**
- `Game_ID` ссылается на `Games(Game_ID)`
- `Discount_ID` ссылается на `Discounts(Discount_ID)`
- Одна скидка может применяться к нескольким играм
- Одна игра может участвовать в нескольких скидках
- Составной первичный ключ: `PRIMARY KEY (Game_ID, Discount_ID)`


### 15. Game_Price_History - история изменения цен

Хранит историю изменения стоимости видеоигр

| Поле | Тип данных | Ограничения | Назначение |
|---|---|---|---|
| Price_History_ID | SERIAL | PRIMARY KEY | ID записи |
| Game_ID | INT | NOT NULL, FOREIGN KEY | ID игры |
| Price | NUMERIC(10,2) | NOT NULL, CHECK (Price > 0) | Цена на момент изменения |
| Changed_At | TIMESTAMP | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Дата и время изменения |

**Правила:**
- `Game_ID` ссылается на `Games(Game_ID)`
- Для фиксации изменения цены добавляют новую запись в историю
- История изменения цен сохраняется и не удаляется
- Изменять цены могут менеджер и администратор


## Связи между таблицами

### Связи один ко многим (1:N)
| Первая таблица | Вторая таблица | Связь |
|---|---|---|
| Customers | Orders | Один покупатель может иметь несколько заказов |
| Employees | Orders | Один сотрудник может отвечать за несколько заказов |
| Orders | Order_Items | Один заказ может содержать несколько позиций |
| Games | Order_Items | Одна игра может встречаться в разных заказах |
| Orders | Payments | Один заказ может иметь несколько попыток оплаты |
| Games | Game_Keys | Одна игра может иметь несколько ключей |
| Order_Items | Game_Keys | Одна позиция заказа может быть связана с несколькими ключами |
| Suppliers | Deliveries | Один поставщик может иметь несколько поставок |
| Deliveries | Delivery_Items | Одна поставка может содержать несколько позиций |
| Games | Delivery_Items | Одна игра может поступать в разных поставках |
| Games | Game_Price_History | У одной игры может быть несколько записей об изменении цены |
| Discounts | Game_Discounts | Одна скидка может относиться к нескольким играм |
| Games | Game_Discounts | Одна игра может участвовать в нескольких скидках |
| Games | Game_Genres | Одна игра может иметь несколько жанров |
| Genres | Game_Genres | Один жанр может быть у нескольких игр |

### Связи многие ко многим (M:N)
| Первая таблица | Вторая таблица | Связующая таблица |
|---|---|---|
| Games | Genres | Game_Genres |
| Games | Discounts | Game_Discounts |
| Orders | Games | Order_Items |
| Deliveries | Games | Delivery_Items |


Связи проходят по одноимённым полям ID из описания таблиц. Для Game_Keys и Order_Items используются сразу два поля - Order_Item_ID и Game_ID.

## Нормализация базы данных
1. В процессе проектирования таблица Games была связана с отдельными таблицами Genres и Game_Genres
2. Это было сделано потому, что одна игра может иметь несколько жанров, а один жанр может относиться к нескольким играм
3. Если бы жанры хранились непосредственно в таблице Games, пришлось бы записывать несколько жанров в одном поле или повторять информацию
4. Поэтому была создана связующая таблица Game_Genres, которая позволяет правильно организовать связь многие ко многим (M:N)
5. Такое разделение уменьшает дублирование данных и упрощает работу с базой данных


## Будущий отчёт

**Вопрос:** Какие видеоигры имеют наибольшее количество продаж за выбранный период и какую выручку они принесли магазину HStore?

Для формирования отчёта потребуются следующие таблицы:

- `Games` - названия видеоигр
- `Order_Items` - количество проданных копий и цена игры
- `Orders` - даты создания заказов и их статусы
- Payments - проверка успешной оплаты на полную сумму

Выручка равна сумме Quantity × Unit_Price по выполненным заказам с успешной оплатой на полную сумму. Проверка через EXISTS исключает повторный учёт при нескольких попытках оплаты. Группировка по месяцу создания заказа и названию объединяет платформы. В отчёт входят игры с продажами от двух копий.

## ER-диаграмма базы данных
```mermaid
erDiagram
    Employees {
        SERIAL Employee_ID PK
        VARCHAR First_Name
        VARCHAR Last_Name
        VARCHAR Phone
        VARCHAR Password_Hash
        VARCHAR Role
        BOOLEAN Is_Active
    }

    Customers {
        SERIAL Customer_ID PK
        VARCHAR First_Name
        VARCHAR Last_Name
        VARCHAR Phone
        VARCHAR Password_Hash
        BOOLEAN Phone_Verified
        DATE Registration_Date
        BOOLEAN Is_Active
    }

    Games {
        SERIAL Game_ID PK
        VARCHAR Title
        VARCHAR Platform
        NUMERIC Price
        DATE Release_Date
        VARCHAR Cover_URL
        BOOLEAN Is_Active
    }

    Genres {
        SERIAL Genre_ID PK
        VARCHAR Genre_Name
    }

    Game_Genres {
        INT Game_ID PK, FK
        INT Genre_ID PK, FK
    }

    Orders {
        SERIAL Order_ID PK
        INT Customer_ID FK
        INT Employee_ID FK
        TIMESTAMP Created_At
        VARCHAR Status
        NUMERIC Total_Amount
    }

    Order_Items {
        SERIAL Order_Item_ID PK
        INT Order_ID FK
        INT Game_ID FK
        INT Quantity
        NUMERIC Unit_Price
    }

    Payments {
        SERIAL Payment_ID PK
        INT Order_ID FK
        NUMERIC Amount
        TIMESTAMP Payment_Date
        VARCHAR Status
        VARCHAR Payment_Method
    }

    Game_Keys {
        SERIAL Key_ID PK
        INT Game_ID FK
        INT Order_Item_ID FK
        VARCHAR Key_Value
        VARCHAR Status
    }

    Suppliers {
        SERIAL Supplier_ID PK
        VARCHAR Company_Name
        VARCHAR Phone
        VARCHAR Country
    }

    Deliveries {
        SERIAL Delivery_ID PK
        INT Supplier_ID FK
        TIMESTAMP Delivery_Date
    }

    Delivery_Items {
        SERIAL Delivery_Item_ID PK
        INT Delivery_ID FK
        INT Game_ID FK
        INT Quantity
    }

    Discounts {
        SERIAL Discount_ID PK
        VARCHAR Discount_Name
        NUMERIC Discount_Percent
        VARCHAR Promo_Code
        BOOLEAN Is_Used
    }

    Game_Discounts {
        INT Game_ID PK, FK
        INT Discount_ID PK, FK
    }

    Game_Price_History {
        SERIAL Price_History_ID PK
        INT Game_ID FK
        NUMERIC Price
        TIMESTAMP Changed_At
    }

    Employees o|--o{ Orders : processes
    Customers ||--o{ Orders : places
    Orders ||--o{ Order_Items : contains
    Games ||--o{ Order_Items : included_in
    Orders ||--o{ Payments : has
    Games ||--o{ Game_Keys : has
    Order_Items o|--o{ Game_Keys : receives
    Suppliers ||--o{ Deliveries : supplies
    Deliveries ||--o{ Delivery_Items : contains
    Games ||--o{ Delivery_Items : delivered
    Games ||--o{ Game_Price_History : has
    Games ||--o{ Game_Genres : has
    Genres ||--o{ Game_Genres : classifies
    Games ||--o{ Game_Discounts : has
    Discounts ||--o{ Game_Discounts : applies
```

## Тестовый период отчёта

Контрольные результаты относятся к пустой базе после однократного запуска `schema.sql` и `seed.sql`, до добавления новых заказов.

```sql
SELECT Order_ID, Created_At, Status, Total_Amount
FROM Orders
WHERE Status = 'Выполнен'
  AND Created_At >= TIMESTAMP '2026-03-10 14:25:00'
  AND Created_At < TIMESTAMP '2026-03-20 14:05:00'
ORDER BY Created_At;
```

Запрос вернул 8 выполненных заказов с номерами 1, 4, 7, 9, 11, 14, 16 и 18.

| Заказ | Created_At | Статус | Результат |
|---|---|---|---|
| №1 | 2026-03-10 14:25:00 | Выполнен | Включён по нижней границе `>=` |
| №20 | 2026-03-20 14:05:00 | Выполнен | Исключён по верхней границе `<` |


## Порядок запуска скриптов

1. Создать базу данных HStore в PostgreSQL
2. Выполнить `schema.sql` для создания таблиц и ограничений
3. Выполнить `seed.sql` для заполнения таблиц тестовыми данными
4. Выполнить SQL-запросы для проверки количества записей и ограничений
5. Проверить границы периода запросом из раздела «Тестовый период отчёта».

## Количество записей в таблицах

| Таблица | Количество записей |
|---|---:|
| Employees | 20 |
| Customers | 20 |
| Games | 40 |
| Genres | 20 |
| Game_Genres | 120 |
| Orders | 20 |
| Order_Items | 27 |
| Payments | 20 |
| Game_Keys | 22 |
| Suppliers | 20 |
| Deliveries | 20 |
| Delivery_Items | 20 |
| Discounts | 20 |
| Game_Discounts | 20 |
| Game_Price_History | 20 |


В исходных данных 7 доступных ключей с `Order_Item_ID IS NULL`. Для 17 игр нет позиций заказа. Заказы №1 и №4 имеют разные суммы (2498 и 3499 руб.).

## Проверка ограничений

Выполните каждый INSERT отдельно после загрузки данных, вне общей транзакции. Обе ошибки ожидаемы. Число строк в `Game_Keys` остаётся равным 22.

### Тест 1. Проданный ключ без позиции заказа

```sql
INSERT INTO Game_Keys (Game_ID, Order_Item_ID, Key_Value, Status)
VALUES (1, NULL, 'TEST-INVALID-SOLD-001', 'Продан');
```

PostgreSQL отклонил вставку по ограничению `game_keys_check` (CHECK, SQLSTATE `23514`). Игра №1 существует, но для статуса «Продан» требуется позиция заказа.

### Тест 2. Привязка ключа к позиции другой игры

Проверим, каким играм принадлежат позиции.

```sql
SELECT oi.Order_Item_ID, oi.Game_ID, g.Title
FROM Order_Items oi
JOIN Games g ON g.Game_ID = oi.Game_ID
WHERE oi.Order_Item_ID IN (1, 2)
ORDER BY oi.Order_Item_ID;
```

| Order_Item_ID | Game_ID | Title |
|---:|---:|---|
| 1 | 3 | Red Dead Redemption 2 |
| 2 | 1 | Grand Theft Auto V |

Попробуем привязать ключ игры №3 к позиции №2, которая относится к игре №1.

```sql
INSERT INTO Game_Keys (Game_ID, Order_Item_ID, Key_Value, Status)
VALUES (3, 2, 'TEST-INVALID-GAME-002', 'Продан');
```

PostgreSQL отклонил вставку по ограничению `game_keys_order_item_id_game_id_fkey` (составной внешний ключ, SQLSTATE `23503`). Оба идентификатора существуют, но в `Order_Items` нет пары `(Order_Item_ID, Game_ID) = (2, 3)`.

### Проверка после обоих тестов

```sql
SELECT COUNT(*) AS total_keys,
       COUNT(*) FILTER (WHERE Key_Value IN ('TEST-INVALID-SOLD-001', 'TEST-INVALID-GAME-002')) AS test_keys
FROM Game_Keys;
```

Результат проверки - `total_keys = 22`, `test_keys = 0`.

## Запуск интерфейса

Откройте index.html в Edge или Chrome из распакованной папки. Для воспроизведения остатков на отдельной чистой базе выполните schema.sql, seed.sql, затем demo_stock.sql и первый запрос из queries.sql. Данные раздела продаж соответствуют первому отчёту reports.sql.

В ДЗ 7 выбор игр и сумма оформлены средствами HTML и CSS. Поиск и фильтрация представлены в виде полей формы.
