-- =========================================================
-- SEED DATA for Online Store DB (Oracle)
-- Assumes schema/ddl.sql has been executed successfully
-- =========================================================

SET DEFINE OFF;

-- Optional: clean data if tables are not empty
DELETE FROM AUDIT_LOG;
DELETE FROM PAYMENT;
DELETE FROM ORDER_ITEM;
DELETE FROM PRODUCT_PRICE_HISTORY;
DELETE FROM CUSTOMER_ORDER;
DELETE FROM ADDRESS;
DELETE FROM PRODUCT;
DELETE FROM CATEGORY;
DELETE FROM CUSTOMER;
DELETE FROM STAFF_USER;

COMMIT;

-- =========================================================
-- 1. STAFF_USER (няколко служители)
-- =========================================================

INSERT ALL
  INTO STAFF_USER (staff_id, username, full_name, role) VALUES (1, 'admin',   'Admin User',       'ADMIN')
  INTO STAFF_USER (staff_id, username, full_name, role) VALUES (2, 'manager', 'Manager User',     'MANAGER')
  INTO STAFF_USER (staff_id, username, full_name, role) VALUES (3, 'staff1',  'Staff One',        'STAFF')
  INTO STAFF_USER (staff_id, username, full_name, role) VALUES (4, 'staff2',  'Staff Two',        'STAFF')
SELECT * FROM dual;

COMMIT;

-- =========================================================
-- 2. CUSTOMER (50 клиента)
-- =========================================================

INSERT ALL
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (1,  'Customer1',  'Last1',  'customer1@example.com',  '+35980000001', TO_TIMESTAMP('2025-01-01 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (2,  'Customer2',  'Last2',  'customer2@example.com',  '+35980000002', TO_TIMESTAMP('2025-01-02 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (3,  'Customer3',  'Last3',  'customer3@example.com',  '+35980000003', TO_TIMESTAMP('2025-01-03 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (4,  'Customer4',  'Last4',  'customer4@example.com',  '+35980000004', TO_TIMESTAMP('2025-01-04 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (5,  'Customer5',  'Last5',  'customer5@example.com',  '+35980000005', TO_TIMESTAMP('2025-01-05 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (6,  'Customer6',  'Last6',  'customer6@example.com',  '+35980000006', TO_TIMESTAMP('2025-01-06 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (7,  'Customer7',  'Last7',  'customer7@example.com',  '+35980000007', TO_TIMESTAMP('2025-01-07 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (8,  'Customer8',  'Last8',  'customer8@example.com',  '+35980000008', TO_TIMESTAMP('2025-01-08 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (9,  'Customer9',  'Last9',  'customer9@example.com',  '+35980000009', TO_TIMESTAMP('2025-01-09 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (10, 'Customer10', 'Last10', 'customer10@example.com', '+35980000010', TO_TIMESTAMP('2025-01-10 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (11, 'Customer11', 'Last11', 'customer11@example.com', '+35980000011', TO_TIMESTAMP('2025-01-11 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (12, 'Customer12', 'Last12', 'customer12@example.com', '+35980000012', TO_TIMESTAMP('2025-01-12 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (13, 'Customer13', 'Last13', 'customer13@example.com', '+35980000013', TO_TIMESTAMP('2025-01-13 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (14, 'Customer14', 'Last14', 'customer14@example.com', '+35980000014', TO_TIMESTAMP('2025-01-14 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (15, 'Customer15', 'Last15', 'customer15@example.com', '+35980000015', TO_TIMESTAMP('2025-01-15 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (16, 'Customer16', 'Last16', 'customer16@example.com', '+35980000016', TO_TIMESTAMP('2025-01-16 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (17, 'Customer17', 'Last17', 'customer17@example.com', '+35980000017', TO_TIMESTAMP('2025-01-17 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (18, 'Customer18', 'Last18', 'customer18@example.com', '+35980000018', TO_TIMESTAMP('2025-01-18 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (19, 'Customer19', 'Last19', 'customer19@example.com', '+35980000019', TO_TIMESTAMP('2025-01-19 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (20, 'Customer20', 'Last20', 'customer20@example.com', '+35980000020', TO_TIMESTAMP('2025-01-20 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (21, 'Customer21', 'Last21', 'customer21@example.com', '+35980000021', TO_TIMESTAMP('2025-01-21 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (22, 'Customer22', 'Last22', 'customer22@example.com', '+35980000022', TO_TIMESTAMP('2025-01-22 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (23, 'Customer23', 'Last23', 'customer23@example.com', '+35980000023', TO_TIMESTAMP('2025-01-23 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (24, 'Customer24', 'Last24', 'customer24@example.com', '+35980000024', TO_TIMESTAMP('2025-01-24 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (25, 'Customer25', 'Last25', 'customer25@example.com', '+35980000025', TO_TIMESTAMP('2025-01-25 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (26, 'Customer26', 'Last26', 'customer26@example.com', '+35980000026', TO_TIMESTAMP('2025-01-26 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (27, 'Customer27', 'Last27', 'customer27@example.com', '+35980000027', TO_TIMESTAMP('2025-01-27 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (28, 'Customer28', 'Last28', 'customer28@example.com', '+35980000028', TO_TIMESTAMP('2025-01-28 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (29, 'Customer29', 'Last29', 'customer29@example.com', '+35980000029', TO_TIMESTAMP('2025-01-29 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (30, 'Customer30', 'Last30', 'customer30@example.com', '+35980000030', TO_TIMESTAMP('2025-01-30 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (31, 'Customer31', 'Last31', 'customer31@example.com', '+35980000031', TO_TIMESTAMP('2025-02-01 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (32, 'Customer32', 'Last32', 'customer32@example.com', '+35980000032', TO_TIMESTAMP('2025-02-02 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (33, 'Customer33', 'Last33', 'customer33@example.com', '+35980000033', TO_TIMESTAMP('2025-02-03 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (34, 'Customer34', 'Last34', 'customer34@example.com', '+35980000034', TO_TIMESTAMP('2025-02-04 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (35, 'Customer35', 'Last35', 'customer35@example.com', '+35980000035', TO_TIMESTAMP('2025-02-05 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (36, 'Customer36', 'Last36', 'customer36@example.com', '+35980000036', TO_TIMESTAMP('2025-02-06 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (37, 'Customer37', 'Last37', 'customer37@example.com', '+35980000037', TO_TIMESTAMP('2025-02-07 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (38, 'Customer38', 'Last38', 'customer38@example.com', '+35980000038', TO_TIMESTAMP('2025-02-08 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (39, 'Customer39', 'Last39', 'customer39@example.com', '+35980000039', TO_TIMESTAMP('2025-02-09 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (40, 'Customer40', 'Last40', 'customer40@example.com', '+35980000040', TO_TIMESTAMP('2025-02-10 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (41, 'Customer41', 'Last41', 'customer41@example.com', '+35980000041', TO_TIMESTAMP('2025-02-11 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (42, 'Customer42', 'Last42', 'customer42@example.com', '+35980000042', TO_TIMESTAMP('2025-02-12 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (43, 'Customer43', 'Last43', 'customer43@example.com', '+35980000043', TO_TIMESTAMP('2025-02-13 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (44, 'Customer44', 'Last44', 'customer44@example.com', '+35980000044', TO_TIMESTAMP('2025-02-14 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (45, 'Customer45', 'Last45', 'customer45@example.com', '+35980000045', TO_TIMESTAMP('2025-02-15 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (46, 'Customer46', 'Last46', 'customer46@example.com', '+35980000046', TO_TIMESTAMP('2025-02-16 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (47, 'Customer47', 'Last47', 'customer47@example.com', '+35980000047', TO_TIMESTAMP('2025-02-17 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (48, 'Customer48', 'Last48', 'customer48@example.com', '+35980000048', TO_TIMESTAMP('2025-02-18 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (49, 'Customer49', 'Last49', 'customer49@example.com', '+35980000049', TO_TIMESTAMP('2025-02-19 10:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO CUSTOMER (customer_id, first_name, last_name, email, phone, created_at) VALUES (50, 'Customer50', 'Last50', 'customer50@example.com', '+35980000050', TO_TIMESTAMP('2025-02-20 10:00:00','YYYY-MM-DD HH24:MI:SS'))
SELECT * FROM dual;

COMMIT;

-- =========================================================
-- 3. ADDRESS (по 1 адрес за всеки клиент)
-- =========================================================

INSERT ALL
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (1, 1,  'Street 1, No 1',  'Sofia', '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (2, 2,  'Street 2, No 2',  'Sofia', '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (3, 3,  'Street 3, No 3',  'Plovdiv','4000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (4, 4,  'Street 4, No 4',  'Varna',  '9000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (5, 5,  'Street 5, No 5',  'Burgas', '8000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (6, 6,  'Street 6, No 6',  'Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (7, 7,  'Street 7, No 7',  'Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (8, 8,  'Street 8, No 8',  'Plovdiv','4000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (9, 9,  'Street 9, No 9',  'Varna',  '9000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (10,10, 'Street 10, No10','Burgas', '8000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (11,11,'Street 11, No11','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (12,12,'Street 12, No12','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (13,13,'Street 13, No13','Plovdiv','4000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (14,14,'Street 14, No14','Varna',  '9000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (15,15,'Street 15, No15','Burgas', '8000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (16,16,'Street 16, No16','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (17,17,'Street 17, No17','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (18,18,'Street 18, No18','Plovdiv','4000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (19,19,'Street 19, No19','Varna',  '9000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (20,20,'Street 20, No20','Burgas', '8000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (21,21,'Street 21, No21','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (22,22,'Street 22, No22','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (23,23,'Street 23, No23','Plovdiv','4000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (24,24,'Street 24, No24','Varna',  '9000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (25,25,'Street 25, No25','Burgas', '8000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (26,26,'Street 26, No26','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (27,27,'Street 27, No27','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (28,28,'Street 28, No28','Plovdiv','4000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (29,29,'Street 29, No29','Varna',  '9000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (30,30,'Street 30, No30','Burgas', '8000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (31,31,'Street 31, No31','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (32,32,'Street 32, No32','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (33,33,'Street 33, No33','Plovdiv','4000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (34,34,'Street 34, No34','Varna',  '9000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (35,35,'Street 35, No35','Burgas', '8000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (36,36,'Street 36, No36','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (37,37,'Street 37, No37','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (38,38,'Street 38, No38','Plovdiv','4000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (39,39,'Street 39, No39','Varna',  '9000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (40,40,'Street 40, No40','Burgas', '8000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (41,41,'Street 41, No41','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (42,42,'Street 42, No42','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (43,43,'Street 43, No43','Plovdiv','4000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (44,44,'Street 44, No44','Varna',  '9000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (45,45,'Street 45, No45','Burgas', '8000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (46,46,'Street 46, No46','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (47,47,'Street 47, No47','Sofia',  '1000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (48,48,'Street 48, No48','Plovdiv','4000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (49,49,'Street 49, No49','Varna',  '9000', 'Bulgaria', 'Y')
  INTO ADDRESS (address_id, customer_id, street, city, postal_code, country, is_default) VALUES (50,50,'Street 50, No50','Burgas', '8000', 'Bulgaria', 'Y')
SELECT * FROM dual;

COMMIT;

-- =========================================================
-- 4. CATEGORY (5 категории)
-- =========================================================

INSERT ALL
  INTO CATEGORY (category_id, name, description) VALUES (1, 'Laptops',    'Portable computers and ultrabooks')
  INTO CATEGORY (category_id, name, description) VALUES (2, 'Smartphones','Mobile phones and smartphones')
  INTO CATEGORY (category_id, name, description) VALUES (3, 'Audio',      'Headphones, speakers and microphones')
  INTO CATEGORY (category_id, name, description) VALUES (4, 'Accessories','Cables, chargers and adapters')
  INTO CATEGORY (category_id, name, description) VALUES (5, 'Monitors',   'PC monitors and displays')
SELECT * FROM dual;

COMMIT;

-- =========================================================
-- 5. PRODUCT (50 продукта, част от тях с 0 наличност)
-- =========================================================

INSERT ALL
  INTO PRODUCT (product_id, category_id, name, description, unit_price, quantity_in_stock, is_active, created_at)
    VALUES (1, 1, 'Laptop 1', 'Entry-level laptop',  101.00, 10, 'Y', TO_TIMESTAMP('2025-01-01 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT (product_id, category_id, name, description, unit_price, quantity_in_stock, is_active, created_at)
    VALUES (2, 1, 'Laptop 2', 'Mid-range laptop',    102.00,  5, 'Y', TO_TIMESTAMP('2025-01-02 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (3, 1, 'Laptop 3', 'Gaming laptop',       103.00,  0, 'Y', TO_TIMESTAMP('2025-01-03 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (4, 1, 'Laptop 4', 'Business laptop',     104.00,  7, 'Y', TO_TIMESTAMP('2025-01-04 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (5, 1, 'Laptop 5', 'Ultrabook',           105.00, 12, 'Y', TO_TIMESTAMP('2025-01-05 09:00:00','YYYY-MM-DD HH24:MI:SS'))

  INTO PRODUCT VALUES (6, 2, 'Phone 1',  'Budget smartphone',   106.00, 20, 'Y', TO_TIMESTAMP('2025-01-06 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (7, 2, 'Phone 2',  'Mid-range smartphone',107.00, 15, 'Y', TO_TIMESTAMP('2025-01-07 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (8, 2, 'Phone 3',  'Flagship smartphone', 108.00,  3, 'Y', TO_TIMESTAMP('2025-01-08 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (9, 2, 'Phone 4',  'Rugged smartphone',   109.00,  0, 'Y', TO_TIMESTAMP('2025-01-09 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (10,2, 'Phone 5',  'Compact smartphone',  110.00,  8, 'Y', TO_TIMESTAMP('2025-01-10 09:00:00','YYYY-MM-DD HH24:MI:SS'))

  INTO PRODUCT VALUES (11,3, 'Headphones 1', 'Wired headphones',111.00, 30, 'Y', TO_TIMESTAMP('2025-01-11 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (12,3, 'Headphones 2', 'Wireless headphones',112.00, 25,'Y', TO_TIMESTAMP('2025-01-12 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (13,3, 'Headphones 3', 'Gaming headset',   113.00,  0, 'Y', TO_TIMESTAMP('2025-01-13 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (14,3, 'Speaker 1',    'Bluetooth speaker',114.00, 14, 'Y', TO_TIMESTAMP('2025-01-14 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (15,3, 'Microphone 1', 'USB microphone',   115.00,  9, 'Y', TO_TIMESTAMP('2025-01-15 09:00:00','YYYY-MM-DD HH24:MI:SS'))

  INTO PRODUCT VALUES (16,4, 'Cable USB-C',   'USB-C cable 1m', 116.00, 40, 'Y', TO_TIMESTAMP('2025-01-16 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (17,4, 'Cable HDMI',    'HDMI cable 2m',  117.00, 35, 'Y', TO_TIMESTAMP('2025-01-17 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (18,4, 'Charger 30W',   'Phone charger',  118.00, 18, 'Y', TO_TIMESTAMP('2025-01-18 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (19,4, 'Charger 65W',   'Laptop charger', 119.00,  6, 'Y', TO_TIMESTAMP('2025-01-19 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (20,4, 'Docking station','USB-C dock',    120.00,  0, 'N', TO_TIMESTAMP('2025-01-20 09:00:00','YYYY-MM-DD HH24:MI:SS'))

  INTO PRODUCT VALUES (21,5, 'Monitor 21"',   'Basic monitor',  121.00, 11, 'Y', TO_TIMESTAMP('2025-01-21 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (22,5, 'Monitor 24"',   'Full HD monitor',122.00, 13, 'Y', TO_TIMESTAMP('2025-01-22 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (23,5, 'Monitor 27"',   'QHD monitor',    123.00,  4, 'Y', TO_TIMESTAMP('2025-01-23 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (24,5, 'Monitor 32"',   '4K monitor',     124.00,  2, 'Y', TO_TIMESTAMP('2025-01-24 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (25,5, 'Monitor 34" UW','Ultrawide monitor',125.00,0,'Y', TO_TIMESTAMP('2025-01-25 09:00:00','YYYY-MM-DD HH24:MI:SS'))

  -- още 25 продукта (26–50) смесени категории
  INTO PRODUCT VALUES (26,1, 'Laptop 6',   'Student laptop',    126.00,  9, 'Y', TO_TIMESTAMP('2025-02-01 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (27,1, 'Laptop 7',   'Premium ultrabook', 127.00,  3, 'Y', TO_TIMESTAMP('2025-02-02 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (28,2, 'Phone 6',    'Photography phone', 128.00,  6, 'Y', TO_TIMESTAMP('2025-02-03 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (29,2, 'Phone 7',    'Gaming phone',      129.00,  2, 'Y', TO_TIMESTAMP('2025-02-04 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (30,3, 'Speaker 2',  'Smart speaker',     130.00,  8, 'Y', TO_TIMESTAMP('2025-02-05 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (31,3, 'Speaker 3',  'Party speaker',     131.00,  0, 'Y', TO_TIMESTAMP('2025-02-06 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (32,4, 'Cable DP',   'DisplayPort cable', 132.00, 22, 'Y', TO_TIMESTAMP('2025-02-07 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (33,4, 'Adapter USB','USB adapter',       133.00, 17, 'Y', TO_TIMESTAMP('2025-02-08 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (34,5, 'Monitor 19"','Small monitor',     134.00, 10, 'Y', TO_TIMESTAMP('2025-02-09 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (35,5, 'Monitor 29"','WFHD monitor',      135.00,  5, 'Y', TO_TIMESTAMP('2025-02-10 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (36,1, 'Laptop 8',   'Creator laptop',    136.00,  4, 'Y', TO_TIMESTAMP('2025-02-11 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (37,1, 'Laptop 9',   'Workstation',       137.00,  1, 'Y', TO_TIMESTAMP('2025-02-12 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (38,2, 'Phone 8',    'Entry 5G phone',    138.00,  9, 'Y', TO_TIMESTAMP('2025-02-13 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (39,2, 'Phone 9',    'Foldable phone',    139.00,  0, 'Y', TO_TIMESTAMP('2025-02-14 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (40,3, 'Headphones 4','Studio headphones',140.00,  6,'Y', TO_TIMESTAMP('2025-02-15 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (41,3, 'Microphone 2','Streaming mic',    141.00,  7,'Y', TO_TIMESTAMP('2025-02-16 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (42,4, 'Hub USB 3.0','USB hub',           142.00, 19,'Y', TO_TIMESTAMP('2025-02-17 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (43,4, 'Power strip','Surge protector',   143.00, 14,'Y', TO_TIMESTAMP('2025-02-18 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (44,5, 'Monitor 25"','Office monitor',    144.00, 16,'Y', TO_TIMESTAMP('2025-02-19 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (45,5, 'Monitor 38"','UltraWide 4K',      145.00,  2,'Y', TO_TIMESTAMP('2025-02-20 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (46,1, 'Laptop 10',  'Business ultrabook',146.00,  3,'Y', TO_TIMESTAMP('2025-02-21 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (47,2, 'Phone 10',   'Business phone',    147.00,  5,'Y', TO_TIMESTAMP('2025-02-22 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (48,3, 'Speaker 4',  'Portable speaker',  148.00, 12,'Y', TO_TIMESTAMP('2025-02-23 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (49,4, 'Cable combo','Cable set',         149.00, 21,'Y', TO_TIMESTAMP('2025-02-24 09:00:00','YYYY-MM-DD HH24:MI:SS'))
  INTO PRODUCT VALUES (50,5, 'Monitor 30"','Designer monitor',  150.00,  0,'Y', TO_TIMESTAMP('2025-02-25 09:00:00','YYYY-MM-DD HH24:MI:SS'))
SELECT * FROM dual;

COMMIT;

-- =========================================================
-- 6. PRODUCT_PRICE_HISTORY (няколко примера)
-- =========================================================

INSERT ALL
  INTO PRODUCT_PRICE_HISTORY (price_history_id, product_id, valid_from, unit_price)
    VALUES (1, 1, TO_TIMESTAMP('2024-12-01 00:00:00','YYYY-MM-DD HH24:MI:SS'), 99.00)
  INTO PRODUCT_PRICE_HISTORY (price_history_id, product_id, valid_from, unit_price)
    VALUES (2, 1, TO_TIMESTAMP('2025-01-01 00:00:00','YYYY-MM-DD HH24:MI:SS'), 101.00)
  INTO PRODUCT_PRICE_HISTORY (price_history_id, product_id, valid_from, unit_price)
    VALUES (3, 10,TO_TIMESTAMP('2024-11-15 00:00:00','YYYY-MM-DD HH24:MI:SS'), 120.00)
  INTO PRODUCT_PRICE_HISTORY (price_history_id, product_id, valid_from, unit_price)
    VALUES (4, 10,TO_TIMESTAMP('2025-01-10 00:00:00','YYYY-MM-DD HH24:MI:SS'), 110.00)
SELECT * FROM dual;

COMMIT;

-- =========================================================
-- 7. CUSTOMER_ORDER (50 поръчки – по 1 продукт в всяка)
--    order_id = 1..50, customer_id и address_id по същия номер
--    total_amount = unit_price на продукта, quantity = 1
-- =========================================================

INSERT ALL
  INTO CUSTOMER_ORDER (order_id, customer_id, shipping_address_id, order_date, status, total_amount)
    VALUES (1,  1,  1,  TO_TIMESTAMP('2025-03-01 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED', 101.00)
  INTO CUSTOMER_ORDER VALUES (2,  2,  2,  TO_TIMESTAMP('2025-03-01 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED', 102.00)
  INTO CUSTOMER_ORDER VALUES (3,  3,  3,  TO_TIMESTAMP('2025-03-01 12:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED', 103.00)
  INTO CUSTOMER_ORDER VALUES (4,  4,  4,  TO_TIMESTAMP('2025-03-02 09:30:00','YYYY-MM-DD HH24:MI:SS'), 'SHIPPED',   104.00)
  INTO CUSTOMER_ORDER VALUES (5,  5,  5,  TO_TIMESTAMP('2025-03-02 10:30:00','YYYY-MM-DD HH24:MI:SS'), 'SHIPPED',   105.00)
  INTO CUSTOMER_ORDER VALUES (6,  6,  6,  TO_TIMESTAMP('2025-03-02 11:30:00','YYYY-MM-DD HH24:MI:SS'), 'PROCESSING',106.00)
  INTO CUSTOMER_ORDER VALUES (7,  7,  7,  TO_TIMESTAMP('2025-03-03 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'PROCESSING',107.00)
  INTO CUSTOMER_ORDER VALUES (8,  8,  8,  TO_TIMESTAMP('2025-03-03 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',       108.00)
  INTO CUSTOMER_ORDER VALUES (9,  9,  9,  TO_TIMESTAMP('2025-03-03 12:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',       109.00)
  INTO CUSTOMER_ORDER VALUES (10,10,10,  TO_TIMESTAMP('2025-03-04 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'CANCELLED',  110.00)
  INTO CUSTOMER_ORDER VALUES (11,11,11,  TO_TIMESTAMP('2025-03-04 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  111.00)
  INTO CUSTOMER_ORDER VALUES (12,12,12,  TO_TIMESTAMP('2025-03-04 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  112.00)
  INTO CUSTOMER_ORDER VALUES (13,13,13,  TO_TIMESTAMP('2025-03-04 12:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  113.00)
  INTO CUSTOMER_ORDER VALUES (14,14,14,  TO_TIMESTAMP('2025-03-05 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'SHIPPED',    114.00)
  INTO CUSTOMER_ORDER VALUES (15,15,15,  TO_TIMESTAMP('2025-03-05 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'SHIPPED',    115.00)
  INTO CUSTOMER_ORDER VALUES (16,16,16,  TO_TIMESTAMP('2025-03-05 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'PROCESSING', 116.00)
  INTO CUSTOMER_ORDER VALUES (17,17,17,  TO_TIMESTAMP('2025-03-06 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        117.00)
  INTO CUSTOMER_ORDER VALUES (18,18,18,  TO_TIMESTAMP('2025-03-06 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        118.00)
  INTO CUSTOMER_ORDER VALUES (19,19,19,  TO_TIMESTAMP('2025-03-06 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        119.00)
  INTO CUSTOMER_ORDER VALUES (20,20,20,  TO_TIMESTAMP('2025-03-07 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'CANCELLED',  120.00)
  INTO CUSTOMER_ORDER VALUES (21,21,21,  TO_TIMESTAMP('2025-03-07 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  121.00)
  INTO CUSTOMER_ORDER VALUES (22,22,22,  TO_TIMESTAMP('2025-03-07 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  122.00)
  INTO CUSTOMER_ORDER VALUES (23,23,23,  TO_TIMESTAMP('2025-03-07 12:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  123.00)
  INTO CUSTOMER_ORDER VALUES (24,24,24,  TO_TIMESTAMP('2025-03-08 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'SHIPPED',    124.00)
  INTO CUSTOMER_ORDER VALUES (25,25,25,  TO_TIMESTAMP('2025-03-08 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'SHIPPED',    125.00)
  INTO CUSTOMER_ORDER VALUES (26,26,26,  TO_TIMESTAMP('2025-03-08 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'PROCESSING', 126.00)
  INTO CUSTOMER_ORDER VALUES (27,27,27,  TO_TIMESTAMP('2025-03-09 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        127.00)
  INTO CUSTOMER_ORDER VALUES (28,28,28,  TO_TIMESTAMP('2025-03-09 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        128.00)
  INTO CUSTOMER_ORDER VALUES (29,29,29,  TO_TIMESTAMP('2025-03-09 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        129.00)
  INTO CUSTOMER_ORDER VALUES (30,30,30,  TO_TIMESTAMP('2025-03-10 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'CANCELLED',  130.00)
  INTO CUSTOMER_ORDER VALUES (31,31,31,  TO_TIMESTAMP('2025-03-10 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  131.00)
  INTO CUSTOMER_ORDER VALUES (32,32,32,  TO_TIMESTAMP('2025-03-10 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  132.00)
  INTO CUSTOMER_ORDER VALUES (33,33,33,  TO_TIMESTAMP('2025-03-11 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  133.00)
  INTO CUSTOMER_ORDER VALUES (34,34,34,  TO_TIMESTAMP('2025-03-11 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'SHIPPED',    134.00)
  INTO CUSTOMER_ORDER VALUES (35,35,35,  TO_TIMESTAMP('2025-03-11 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'SHIPPED',    135.00)
  INTO CUSTOMER_ORDER VALUES (36,36,36,  TO_TIMESTAMP('2025-03-12 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'PROCESSING', 136.00)
  INTO CUSTOMER_ORDER VALUES (37,37,37,  TO_TIMESTAMP('2025-03-12 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'PROCESSING', 137.00)
  INTO CUSTOMER_ORDER VALUES (38,38,38,  TO_TIMESTAMP('2025-03-12 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        138.00)
  INTO CUSTOMER_ORDER VALUES (39,39,39,  TO_TIMESTAMP('2025-03-13 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        139.00)
  INTO CUSTOMER_ORDER VALUES (40,40,40,  TO_TIMESTAMP('2025-03-13 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'CANCELLED',  140.00)
  INTO CUSTOMER_ORDER VALUES (41,41,41,  TO_TIMESTAMP('2025-03-14 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  141.00)
  INTO CUSTOMER_ORDER VALUES (42,42,42,  TO_TIMESTAMP('2025-03-14 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  142.00)
  INTO CUSTOMER_ORDER VALUES (43,43,43,  TO_TIMESTAMP('2025-03-14 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'DELIVERED',  143.00)
  INTO CUSTOMER_ORDER VALUES (44,44,44,  TO_TIMESTAMP('2025-03-15 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'SHIPPED',    144.00)
  INTO CUSTOMER_ORDER VALUES (45,45,45,  TO_TIMESTAMP('2025-03-15 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'SHIPPED',    145.00)
  INTO CUSTOMER_ORDER VALUES (46,46,46,  TO_TIMESTAMP('2025-03-16 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'PROCESSING', 146.00)
  INTO CUSTOMER_ORDER VALUES (47,47,47,  TO_TIMESTAMP('2025-03-16 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        147.00)
  INTO CUSTOMER_ORDER VALUES (48,48,48,  TO_TIMESTAMP('2025-03-16 11:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        148.00)
  INTO CUSTOMER_ORDER VALUES (49,49,49,  TO_TIMESTAMP('2025-03-17 09:00:00','YYYY-MM-DD HH24:MI:SS'), 'NEW',        149.00)
  INTO CUSTOMER_ORDER VALUES (50,50,50,  TO_TIMESTAMP('2025-03-17 10:00:00','YYYY-MM-DD HH24:MI:SS'), 'CANCELLED',  150.00)
SELECT * FROM dual;

COMMIT;

-- =========================================================
-- 8. ORDER_ITEM (по 1 ред на поръчка, продукт със същия id)
--    quantity = 1, unit_price = product.unit_price, line_total = unit_price
-- =========================================================

INSERT ALL
  INTO ORDER_ITEM (order_item_id, order_id, product_id, quantity, unit_price, line_total)
    VALUES (1,  1,  1, 1, 101.00, 101.00)
  INTO ORDER_ITEM VALUES (2,  2,  2, 1, 102.00, 102.00)
  INTO ORDER_ITEM VALUES (3,  3,  3, 1, 103.00, 103.00)
  INTO ORDER_ITEM VALUES (4,  4,  4, 1, 104.00, 104.00)
  INTO ORDER_ITEM VALUES (5,  5,  5, 1, 105.00, 105.00)
  INTO ORDER_ITEM VALUES (6,  6,  6, 1, 106.00, 106.00)
  INTO ORDER_ITEM VALUES (7,  7,  7, 1, 107.00, 107.00)
  INTO ORDER_ITEM VALUES (8,  8,  8, 1, 108.00, 108.00)
  INTO ORDER_ITEM VALUES (9,  9,  9, 1, 109.00, 109.00)
  INTO ORDER_ITEM VALUES (10,10,10,1, 110.00, 110.00)
  INTO ORDER_ITEM VALUES (11,11,11,1, 111.00, 111.00)
  INTO ORDER_ITEM VALUES (12,12,12,1, 112.00, 112.00)
  INTO ORDER_ITEM VALUES (13,13,13,1, 113.00, 113.00)
  INTO ORDER_ITEM VALUES (14,14,14,1, 114.00, 114.00)
  INTO ORDER_ITEM VALUES (15,15,15,1, 115.00, 115.00)
  INTO ORDER_ITEM VALUES (16,16,16,1, 116.00, 116.00)
  INTO ORDER_ITEM VALUES (17,17,17,1, 117.00, 117.00)
  INTO ORDER_ITEM VALUES (18,18,18,1, 118.00, 118.00)
  INTO ORDER_ITEM VALUES (19,19,19,1, 119.00, 119.00)
  INTO ORDER_ITEM VALUES (20,20,20,1, 120.00, 120.00)
  INTO ORDER_ITEM VALUES (21,21,21,1, 121.00, 121.00)
  INTO ORDER_ITEM VALUES (22,22,22,1, 122.00, 122.00)
  INTO ORDER_ITEM VALUES (23,23,23,1, 123.00, 123.00)
  INTO ORDER_ITEM VALUES (24,24,24,1, 124.00, 124.00)
  INTO ORDER_ITEM VALUES (25,25,25,1, 125.00, 125.00)
  INTO ORDER_ITEM VALUES (26,26,26,1, 126.00, 126.00)
  INTO ORDER_ITEM VALUES (27,27,27,1, 127.00, 127.00)
  INTO ORDER_ITEM VALUES (28,28,28,1, 128.00, 128.00)
  INTO ORDER_ITEM VALUES (29,29,29,1, 129.00, 129.00)
  INTO ORDER_ITEM VALUES (30,30,30,1, 130.00, 130.00)
  INTO ORDER_ITEM VALUES (31,31,31,1, 131.00, 131.00)
  INTO ORDER_ITEM VALUES (32,32,32,1, 132.00, 132.00)
  INTO ORDER_ITEM VALUES (33,33,33,1, 133.00, 133.00)
  INTO ORDER_ITEM VALUES (34,34,34,1, 134.00, 134.00)
  INTO ORDER_ITEM VALUES (35,35,35,1, 135.00, 135.00)
  INTO ORDER_ITEM VALUES (36,36,36,1, 136.00, 136.00)
  INTO ORDER_ITEM VALUES (37,37,37,1, 137.00, 137.00)
  INTO ORDER_ITEM VALUES (38,38,38,1, 138.00, 138.00)
  INTO ORDER_ITEM VALUES (39,39,39,1, 139.00, 139.00)
  INTO ORDER_ITEM VALUES (40,40,40,1, 140.00, 140.00)
  INTO ORDER_ITEM VALUES (41,41,41,1, 141.00, 141.00)
  INTO ORDER_ITEM VALUES (42,42,42,1, 142.00, 142.00)
  INTO ORDER_ITEM VALUES (43,43,43,1, 143.00, 143.00)
  INTO ORDER_ITEM VALUES (44,44,44,1, 144.00, 144.00)
  INTO ORDER_ITEM VALUES (45,45,45,1, 145.00, 145.00)
  INTO ORDER_ITEM VALUES (46,46,46,1, 146.00, 146.00)
  INTO ORDER_ITEM VALUES (47,47,47,1, 147.00, 147.00)
  INTO ORDER_ITEM VALUES (48,48,48,1, 148.00, 148.00)
  INTO ORDER_ITEM VALUES (49,49,49,1, 149.00, 149.00)
  INTO ORDER_ITEM VALUES (50,50,50,1, 150.00, 150.00)
SELECT * FROM dual;

COMMIT;

-- =========================================================
-- 9. PAYMENT (по 1 плащане на поръчка, различни статуси)
-- =========================================================

INSERT ALL
  INTO PAYMENT (payment_id, order_id, payment_date, amount, method, status, transaction_ref)
    VALUES (1, 1, TO_TIMESTAMP('2025-03-01 10:05:00','YYYY-MM-DD HH24:MI:SS'), 101.00, 'ONLINE', 'SUCCESS', 'TXN001')
  INTO PAYMENT VALUES (2, 2, TO_TIMESTAMP('2025-03-01 11:05:00','YYYY-MM-DD HH24:MI:SS'), 102.00, 'ONLINE', 'SUCCESS', 'TXN002')
  INTO PAYMENT VALUES (3, 3, TO_TIMESTAMP('2025-03-01 12:05:00','YYYY-MM-DD HH24:MI:SS'), 103.00, 'ONLINE', 'SUCCESS', 'TXN003')
  INTO PAYMENT VALUES (4, 4, TO_TIMESTAMP('2025-03-02 09:40:00','YYYY-MM-DD HH24:MI:SS'), 104.00, 'ONLINE', 'SUCCESS', 'TXN004')
  INTO PAYMENT VALUES (5, 5, TO_TIMESTAMP('2025-03-02 10:40:00','YYYY-MM-DD HH24:MI:SS'), 105.00, 'ONLINE', 'SUCCESS', 'TXN005')
  INTO PAYMENT VALUES (6, 6, TO_TIMESTAMP('2025-03-02 11:40:00','YYYY-MM-DD HH24:MI:SS'), 106.00, 'ONLINE', 'PENDING', 'TXN006')
  INTO PAYMENT VALUES (7, 7, TO_TIMESTAMP('2025-03-03 10:05:00','YYYY-MM-DD HH24:MI:SS'), 107.00, 'ONLINE', 'PENDING', 'TXN007')
  INTO PAYMENT VALUES (8, 8, NULL,                                         108.00, 'CASH_ON_DELIVERY', 'PENDING', NULL)
  INTO PAYMENT VALUES (9, 9, NULL,                                         109.00, 'CASH_ON_DELIVERY', 'PENDING', NULL)
  INTO PAYMENT VALUES (10,10,NULL,                                         110.00, 'ONLINE', 'FAILURE', 'TXN010')
  -- останалите плащания – смесени статуси
  INTO PAYMENT VALUES (11,11,TO_TIMESTAMP('2025-03-04 10:05:00','YYYY-MM-DD HH24:MI:SS'),111.00,'ONLINE','SUCCESS','TXN011')
  INTO PAYMENT VALUES (12,12,TO_TIMESTAMP('2025-03-04 11:05:00','YYYY-MM-DD HH24:MI:SS'),112.00,'ONLINE','SUCCESS','TXN012')
  INTO PAYMENT VALUES (13,13,TO_TIMESTAMP('2025-03-04 12:05:00','YYYY-MM-DD HH24:MI:SS'),113.00,'ONLINE','SUCCESS','TXN013')
  INTO PAYMENT VALUES (14,14,TO_TIMESTAMP('2025-03-05 09:10:00','YYYY-MM-DD HH24:MI:SS'),114.00,'ONLINE','SUCCESS','TXN014')
  INTO PAYMENT VALUES (15,15,TO_TIMESTAMP('2025-03-05 10:10:00','YYYY-MM-DD HH24:MI:SS'),115.00,'ONLINE','SUCCESS','TXN015')
  INTO PAYMENT VALUES (16,16,NULL,                                         116.00,'ONLINE','PENDING','TXN016')
  INTO PAYMENT VALUES (17,17,NULL,                                         117.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (18,18,NULL,                                         118.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (19,19,NULL,                                         119.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (20,20,NULL,                                         120.00,'ONLINE','FAILURE','TXN020')
  INTO PAYMENT VALUES (21,21,TO_TIMESTAMP('2025-03-07 10:05:00','YYYY-MM-DD HH24:MI:SS'),121.00,'ONLINE','SUCCESS','TXN021')
  INTO PAYMENT VALUES (22,22,TO_TIMESTAMP('2025-03-07 11:05:00','YYYY-MM-DD HH24:MI:SS'),122.00,'ONLINE','SUCCESS','TXN022')
  INTO PAYMENT VALUES (23,23,TO_TIMESTAMP('2025-03-07 12:05:00','YYYY-MM-DD HH24:MI:SS'),123.00,'ONLINE','SUCCESS','TXN023')
  INTO PAYMENT VALUES (24,24,TO_TIMESTAMP('2025-03-08 09:10:00','YYYY-MM-DD HH24:MI:SS'),124.00,'ONLINE','SUCCESS','TXN024')
  INTO PAYMENT VALUES (25,25,TO_TIMESTAMP('2025-03-08 10:10:00','YYYY-MM-DD HH24:MI:SS'),125.00,'ONLINE','SUCCESS','TXN025')
  INTO PAYMENT VALUES (26,26,NULL,                                         126.00,'ONLINE','PENDING','TXN026')
  INTO PAYMENT VALUES (27,27,NULL,                                         127.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (28,28,NULL,                                         128.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (29,29,NULL,                                         129.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (30,30,NULL,                                         130.00,'ONLINE','FAILURE','TXN030')
  INTO PAYMENT VALUES (31,31,TO_TIMESTAMP('2025-03-10 10:05:00','YYYY-MM-DD HH24:MI:SS'),131.00,'ONLINE','SUCCESS','TXN031')
  INTO PAYMENT VALUES (32,32,TO_TIMESTAMP('2025-03-10 11:05:00','YYYY-MM-DD HH24:MI:SS'),132.00,'ONLINE','SUCCESS','TXN032')
  INTO PAYMENT VALUES (33,33,TO_TIMESTAMP('2025-03-11 09:05:00','YYYY-MM-DD HH24:MI:SS'),133.00,'ONLINE','SUCCESS','TXN033')
  INTO PAYMENT VALUES (34,34,TO_TIMESTAMP('2025-03-11 10:05:00','YYYY-MM-DD HH24:MI:SS'),134.00,'ONLINE','SUCCESS','TXN034')
  INTO PAYMENT VALUES (35,35,TO_TIMESTAMP('2025-03-11 11:05:00','YYYY-MM-DD HH24:MI:SS'),135.00,'ONLINE','SUCCESS','TXN035')
  INTO PAYMENT VALUES (36,36,NULL,                                         136.00,'ONLINE','PENDING','TXN036')
  INTO PAYMENT VALUES (37,37,NULL,                                         137.00,'ONLINE','PENDING','TXN037')
  INTO PAYMENT VALUES (38,38,NULL,                                         138.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (39,39,NULL,                                         139.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (40,40,NULL,                                         140.00,'ONLINE','FAILURE','TXN040')
  INTO PAYMENT VALUES (41,41,TO_TIMESTAMP('2025-03-14 09:05:00','YYYY-MM-DD HH24:MI:SS'),141.00,'ONLINE','SUCCESS','TXN041')
  INTO PAYMENT VALUES (42,42,TO_TIMESTAMP('2025-03-14 10:05:00','YYYY-MM-DD HH24:MI:SS'),142.00,'ONLINE','SUCCESS','TXN042')
  INTO PAYMENT VALUES (43,43,TO_TIMESTAMP('2025-03-14 11:05:00','YYYY-MM-DD HH24:MI:SS'),143.00,'ONLINE','SUCCESS','TXN043')
  INTO PAYMENT VALUES (44,44,TO_TIMESTAMP('2025-03-15 09:10:00','YYYY-MM-DD HH24:MI:SS'),144.00,'ONLINE','SUCCESS','TXN044')
  INTO PAYMENT VALUES (45,45,TO_TIMESTAMP('2025-03-15 10:10:00','YYYY-MM-DD HH24:MI:SS'),145.00,'ONLINE','SUCCESS','TXN045')
  INTO PAYMENT VALUES (46,46,NULL,                                         146.00,'ONLINE','PENDING','TXN046')
  INTO PAYMENT VALUES (47,47,NULL,                                         147.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (48,48,NULL,                                         148.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (49,49,NULL,                                         149.00,'CASH_ON_DELIVERY','PENDING',NULL)
  INTO PAYMENT VALUES (50,50,NULL,                                         150.00,'ONLINE','FAILURE','TXN050')
SELECT * FROM dual;

COMMIT;

-- =========================================================
-- 10. AUDIT_LOG (няколко примерни записа)
-- =========================================================

INSERT ALL
  INTO AUDIT_LOG (audit_id, staff_id, entity_type, entity_id, action, action_date, old_value, new_value)
    VALUES (1, 1, 'ORDER', 1, 'STATUS_CHANGE',
            TO_TIMESTAMP('2025-03-01 10:10:00','YYYY-MM-DD HH24:MI:SS'),
            'NEW', 'DELIVERED')
  INTO AUDIT_LOG (audit_id, staff_id, entity_type, entity_id, action, action_date, old_value, new_value)
    VALUES (2, 2, 'PRODUCT', 3, 'PRICE_UPDATE',
            TO_TIMESTAMP('2025-01-03 08:00:00','YYYY-MM-DD HH24:MI:SS'),
            '99.00', '103.00')
  INTO AUDIT_LOG (audit_id, staff_id, entity_type, entity_id, action, action_date, old_value, new_value)
    VALUES (3, 1, 'ORDER', 10, 'STATUS_CHANGE',
            TO_TIMESTAMP('2025-03-04 09:30:00','YYYY-MM-DD HH24:MI:SS'),
            'NEW', 'CANCELLED')
SELECT * FROM dual;

COMMIT;
