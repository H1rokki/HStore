CREATE TABLE Employees (
    Employee_ID SERIAL PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Phone VARCHAR(20) UNIQUE NOT NULL,
    Password_Hash VARCHAR(255) NOT NULL,
    Role VARCHAR(20) NOT NULL CHECK (Role IN ('Manager', 'Admin')),
    Is_Active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Phone VARCHAR(20) UNIQUE NOT NULL,
    Password_Hash VARCHAR(255) NOT NULL,
    Phone_Verified BOOLEAN NOT NULL DEFAULT FALSE,
    Registration_Date DATE NOT NULL DEFAULT CURRENT_DATE,
    Is_Active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE Games (
    Game_ID SERIAL PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    Platform VARCHAR(50) NOT NULL,
    Price NUMERIC(10,2) NOT NULL CHECK (Price > 0),
    Release_Date DATE,
    Cover_URL VARCHAR(500),
    Is_Active BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (Title, Platform)
);

CREATE TABLE Genres (
    Genre_ID SERIAL PRIMARY KEY,
    Genre_Name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Game_Genres (
    Game_ID INT NOT NULL,
    Genre_ID INT NOT NULL,
    PRIMARY KEY (Game_ID, Genre_ID),
    FOREIGN KEY (Game_ID) REFERENCES Games(Game_ID),
    FOREIGN KEY (Genre_ID) REFERENCES Genres(Genre_ID)
);

CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Employee_ID INT,
    Created_At TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(20) NOT NULL DEFAULT 'Ожидает оплаты',
    Total_Amount NUMERIC(10,2) NOT NULL CHECK (Total_Amount >= 0),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
    FOREIGN KEY (Employee_ID) REFERENCES Employees(Employee_ID),
    CHECK (Status IN ('Ожидает оплаты', 'Оплачен', 'Выполнен', 'Отменён'))
);

CREATE TABLE Order_Items (
    Order_Item_ID SERIAL PRIMARY KEY,
    Order_ID INT NOT NULL,
    Game_ID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    Unit_Price NUMERIC(10,2) NOT NULL CHECK (Unit_Price > 0),
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    FOREIGN KEY (Game_ID) REFERENCES Games(Game_ID),
    UNIQUE (Order_ID, Game_ID),
    UNIQUE (Order_Item_ID, Game_ID)
);

CREATE TABLE Payments (
    Payment_ID SERIAL PRIMARY KEY,
    Order_ID INT NOT NULL,
    Amount NUMERIC(10,2) NOT NULL CHECK (Amount > 0),
    Payment_Date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(30) NOT NULL CHECK (Status IN ('Успешно', 'Неудачно', 'Ожидает оплаты')),
    Payment_Method VARCHAR(30) NOT NULL,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
);

CREATE TABLE Game_Keys (
    Key_ID SERIAL PRIMARY KEY,
    Game_ID INT NOT NULL,
    Order_Item_ID INT,
    Key_Value VARCHAR(255) UNIQUE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Доступен',
    FOREIGN KEY (Game_ID) REFERENCES Games(Game_ID),
    FOREIGN KEY (Order_Item_ID, Game_ID)
        REFERENCES Order_Items(Order_Item_ID, Game_ID),
    CHECK (Status IN ('Доступен', 'Продан')),
    CHECK (
        (Status = 'Доступен' AND Order_Item_ID IS NULL)
        OR
        (Status = 'Продан' AND Order_Item_ID IS NOT NULL)
    )
);

CREATE TABLE Suppliers (
    Supplier_ID SERIAL PRIMARY KEY,
    Company_Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Country VARCHAR(50) NOT NULL
);

CREATE TABLE Deliveries (
    Delivery_ID SERIAL PRIMARY KEY,
    Supplier_ID INT NOT NULL,
    Delivery_Date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Supplier_ID) REFERENCES Suppliers(Supplier_ID)
);

CREATE TABLE Delivery_Items (
    Delivery_Item_ID SERIAL PRIMARY KEY,
    Delivery_ID INT NOT NULL,
    Game_ID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    FOREIGN KEY (Delivery_ID) REFERENCES Deliveries(Delivery_ID),
    FOREIGN KEY (Game_ID) REFERENCES Games(Game_ID)
);

CREATE TABLE Discounts (
    Discount_ID SERIAL PRIMARY KEY,
    Discount_Name VARCHAR(100) NOT NULL,
    Discount_Percent NUMERIC(5,2) NOT NULL
        CHECK (Discount_Percent > 0 AND Discount_Percent <= 100),
    Promo_Code VARCHAR(50) UNIQUE NOT NULL,
    Is_Used BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE Game_Discounts (
    Game_ID INT NOT NULL,
    Discount_ID INT NOT NULL,
    PRIMARY KEY (Game_ID, Discount_ID),
    FOREIGN KEY (Game_ID) REFERENCES Games(Game_ID),
    FOREIGN KEY (Discount_ID) REFERENCES Discounts(Discount_ID)
);

CREATE TABLE Game_Price_History (
    Price_History_ID SERIAL PRIMARY KEY,
    Game_ID INT NOT NULL,
    Price NUMERIC(10,2) NOT NULL CHECK (Price > 0),
    Changed_At TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Game_ID) REFERENCES Games(Game_ID)
);

-- Проданный ключ нельзя удалить, заменить или снова сделать доступным.
CREATE FUNCTION protect_sold_key() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    RAISE EXCEPTION 'Ключ уже выдан' USING ERRCODE = '23514';
END;
$$;

CREATE TRIGGER keep_sold_key BEFORE UPDATE OR DELETE ON game_keys
FOR EACH ROW WHEN (OLD.status = 'Продан') EXECUTE FUNCTION protect_sold_key();

-- Заказ, платёж и выдача записываются разными командами.
-- Проверяем итог при COMMIT, когда готовы все строки операции.
CREATE FUNCTION check_fulfillment() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM orders o
        WHERE o.status IN ('Оплачен','Выполнен')
          AND NOT EXISTS (
              SELECT 1 FROM payments p
              WHERE p.order_id = o.order_id AND p.status = 'Успешно'
                AND p.amount = o.total_amount AND p.payment_date >= o.created_at
          )
    ) THEN
        RAISE EXCEPTION 'Нет полной оплаты заказа' USING ERRCODE = '23514';
    END IF;

    IF EXISTS (
        SELECT 1 FROM orders o LEFT JOIN order_items i USING(order_id)
        WHERE o.status IN ('Оплачен','Выполнен')
        GROUP BY o.order_id
        HAVING sum(i.quantity * i.unit_price) IS DISTINCT FROM o.total_amount
    ) THEN
        RAISE EXCEPTION 'Сумма заказа не совпадает с позициями' USING ERRCODE = '23514';
    END IF;

    IF EXISTS (
        SELECT 1 FROM order_items i JOIN orders o USING(order_id)
        LEFT JOIN game_keys k USING(order_item_id,game_id)
        GROUP BY i.order_item_id,o.status
        HAVING count(k.key_id) <> CASE WHEN o.status='Выполнен' THEN i.quantity ELSE 0 END
    ) THEN
        RAISE EXCEPTION 'Выдача не соответствует статусу или количеству копий' USING ERRCODE = '23514';
    END IF;
    RETURN NULL;
END;
$$;

CREATE CONSTRAINT TRIGGER orders_fulfillment AFTER INSERT OR UPDATE ON orders
DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION check_fulfillment();
CREATE CONSTRAINT TRIGGER payment_fulfillment AFTER UPDATE OR DELETE ON payments
DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION check_fulfillment();
CREATE CONSTRAINT TRIGGER items_fulfillment AFTER INSERT OR UPDATE OR DELETE ON order_items
DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION check_fulfillment();
CREATE CONSTRAINT TRIGGER keys_fulfillment AFTER INSERT OR UPDATE ON game_keys
DEFERRABLE INITIALLY DEFERRED FOR EACH ROW WHEN (NEW.status='Продан')
EXECUTE FUNCTION check_fulfillment();
