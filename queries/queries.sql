-- =========================================================
-- Queries for Online Store DB
-- Covers:
--  - JOIN (incl. M:N)
--  - GROUP BY + HAVING
--  - Subqueries
--  - Set operations
-- Target DBMS: Oracle
-- =========================================================

SET DEFINE OFF;

-------------------------------------------------------------
-- Q1: JOIN – списък с поръчки + клиент и обща сума
-- "Покажи всички поръчки с клиентско име, дата и обща сума."
-------------------------------------------------------------

SELECT
    o.order_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_date,
    o.status,
    o.total_amount
FROM CUSTOMER_ORDER o
JOIN CUSTOMER c ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-------------------------------------------------------------
-- Q2: JOIN – продукти по категории
-- "Покажи всички продукти заедно с имената на категориите."
-------------------------------------------------------------

SELECT
    p.product_id,
    p.name       AS product_name,
    c.name       AS category_name,
    p.unit_price,
    p.quantity_in_stock,
    p.is_active
FROM PRODUCT p
JOIN CATEGORY c ON p.category_id = c.category_id
ORDER BY c.name, p.product_id;

-------------------------------------------------------------
-- Q3: JOIN през M:N (ORDER_ITEM) – клиенти и поръчани продукти
-- "Покажи за всеки ред от поръчка кой клиент какъв продукт е поръчал."
-------------------------------------------------------------

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_id,
    p.product_id,
    p.name       AS product_name,
    oi.quantity,
    oi.unit_price,
    oi.line_total
FROM CUSTOMER c
JOIN CUSTOMER_ORDER o ON c.customer_id = o.customer_id
JOIN ORDER_ITEM     oi ON o.order_id    = oi.order_id
JOIN PRODUCT        p  ON oi.product_id = p.product_id
ORDER BY c.customer_id, o.order_id, p.product_id;

-------------------------------------------------------------
-- Q4: GROUP BY + HAVING – общо похарчени пари от клиент
-- "Намери клиентите, които са похарчили повече от 500 лева."
-------------------------------------------------------------

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    SUM(o.total_amount) AS total_spent
FROM CUSTOMER c
JOIN CUSTOMER_ORDER o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(o.total_amount) > 500
ORDER BY total_spent DESC;

-------------------------------------------------------------
-- Q5: GROUP BY + HAVING – продадено количество по продукт
-- "Намери за всеки продукт общото продадено количество и прихода."
-------------------------------------------------------------

SELECT
    p.product_id,
    p.name AS product_name,
    SUM(oi.quantity)     AS total_quantity_sold,
    SUM(oi.line_total)   AS total_revenue
FROM PRODUCT p
JOIN ORDER_ITEM oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
HAVING SUM(oi.quantity) > 0
ORDER BY total_revenue DESC;

-------------------------------------------------------------
-- Q6: Подзаявка (EXISTS) – клиенти с доставени поръчки
-- "Изведи клиенти, които имат поне една поръчка със статус DELIVERED."
-------------------------------------------------------------

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email
FROM CUSTOMER c
WHERE EXISTS (
    SELECT 1
    FROM CUSTOMER_ORDER o
    WHERE o.customer_id = c.customer_id
      AND o.status = 'DELIVERED'
)
ORDER BY c.customer_id;

-------------------------------------------------------------
-- Q7: Подзаявка – продукти по-скъпи от средната цена
-- "Покажи продуктите, чиято цена е над средната цена на всички продукти."
-------------------------------------------------------------

SELECT
    p.product_id,
    p.name,
    p.unit_price
FROM PRODUCT p
WHERE p.unit_price > (
    SELECT AVG(unit_price) FROM PRODUCT
)
ORDER BY p.unit_price DESC;

-------------------------------------------------------------
-- Q8: Операция с множества (UNION)
-- "Намери клиенти, които:
--    - или имат успешно ONLINE плащане
--    - или имат поръчка с наложен платеж (CASH_ON_DELIVERY)
-- Резултат: обединение на двата набора клиенти."
-------------------------------------------------------------

-- Клиенти с поне едно успешно ONLINE плащане
SELECT DISTINCT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    'SUCCESS_ONLINE_PAYMENT' AS reason
FROM CUSTOMER c
JOIN CUSTOMER_ORDER o ON c.customer_id = o.customer_id
JOIN PAYMENT       p ON o.order_id    = p.order_id
WHERE p.method = 'ONLINE'
  AND p.status = 'SUCCESS'

UNION

-- Клиенти с поръчка, платима с наложен платеж
SELECT DISTINCT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    'CASH_ON_DELIVERY_ORDER' AS reason
FROM CUSTOMER c
JOIN CUSTOMER_ORDER o ON c.customer_id = o.customer_id
JOIN PAYMENT       p ON o.order_id    = p.order_id
WHERE p.method = 'CASH_ON_DELIVERY'
;

-- =========================================================
-- TRIGGERS
-- 1) BEFORE INSERT/UPDATE ON ORDER_ITEM  -> интегритет
-- 2) AFTER UPDATE OF status ON CUSTOMER_ORDER -> одит
-- =========================================================

-------------------------------------------------------------
-- Trigger 1: BEFORE INSERT OR UPDATE ON ORDER_ITEM
-- Цел:
--  - автоматично да изчислява line_total = quantity * unit_price
--  - да проверява дали има достатъчно наличност в PRODUCT
-------------------------------------------------------------

CREATE OR REPLACE TRIGGER TRG_ORDER_ITEM_BI
BEFORE INSERT OR UPDATE ON ORDER_ITEM
FOR EACH ROW
DECLARE
    l_stock PRODUCT.quantity_in_stock%TYPE;
BEGIN
    -- Автоматично изчисляване на междинната сума за реда
    :NEW.line_total := :NEW.quantity * :NEW.unit_price;

    -- Проверка за наличност
    SELECT quantity_in_stock
      INTO l_stock
      FROM PRODUCT
     WHERE product_id = :NEW.product_id;

    IF :NEW.quantity > l_stock THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Not enough stock for product ID ' || :NEW.product_id
        );
    END IF;
END;
/
SHOW ERRORS;


-------------------------------------------------------------
-- Trigger 2: AFTER UPDATE OF status ON CUSTOMER_ORDER
-- Цел:
--  - при промяна на статус на поръчка да се записва запис в AUDIT_LOG
-- Забележка:
--  - staff_id тук е NULL (не знаем кой потребител е), но полето остава
--    за демонстрация и при интеграция с приложение може да се подава.
-------------------------------------------------------------

CREATE OR REPLACE TRIGGER TRG_ORDER_STATUS_AU
AFTER UPDATE OF status ON CUSTOMER_ORDER
FOR EACH ROW
BEGIN
    IF :OLD.status != :NEW.status THEN
        INSERT INTO AUDIT_LOG (
            staff_id,
            entity_type,
            entity_id,
            action,
            action_date,
            old_value,
            new_value
        )
        VALUES (
            NULL,                         -- евентуално по-късно приложение може да подава staff_id
            'ORDER',
            :NEW.order_id,
            'STATUS_CHANGE',
            SYSTIMESTAMP,
            :OLD.status,
            :NEW.status
        );
    END IF;
END;
/
SHOW ERRORS;

-- =========================================================
-- VIEWS
-- 1) Обикновен изглед: VW_ACTIVE_PRODUCTS
-- 2) Материализиран изглед: MV_CUSTOMER_TOTALS
-- =========================================================

-------------------------------------------------------------
-- VIEW 1: VW_ACTIVE_PRODUCTS
-- Често използвана справка:
--  - само активни продукти
--  - с наличност > 0
--  - заедно с името на категорията
-------------------------------------------------------------

CREATE OR REPLACE VIEW VW_ACTIVE_PRODUCTS AS
SELECT
    p.product_id,
    p.name                AS product_name,
    c.name                AS category_name,
    p.unit_price,
    p.quantity_in_stock,
    p.is_active
FROM PRODUCT p
JOIN CATEGORY c ON p.category_id = c.category_id
WHERE p.is_active = 'Y'
  AND p.quantity_in_stock > 0
;

-------------------------------------------------------------
-- MATERIALIZED VIEW: MV_CUSTOMER_TOTALS
-- Обобщение по клиенти:
--  - брой поръчки
--  - общо похарчена сума (total_amount)
-- Използва се за бързи справки за най-ценни клиенти.
-------------------------------------------------------------

CREATE MATERIALIZED VIEW MV_CUSTOMER_TOTALS
BUILD IMMEDIATE
REFRESH COMPLETE ON DEMAND
AS
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(o.order_id)                  AS orders_count,
    SUM(o.total_amount)                AS total_spent
FROM CUSTOMER c
JOIN CUSTOMER_ORDER o
  ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
;
