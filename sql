-- ตารางสถานะ
CREATE TABLE STATUS (
    StatusNo CHAR(2) PRIMARY KEY,
    Descrip VARCHAR(20)
);

-- ตารางประเภทสินค้า
CREATE TABLE PRODUCT_TYPE (
    ProductTypeNo CHAR(5) PRIMARY KEY,
    ProductTypeName VARCHAR(20)
);

-- ตารางผู้ใช้งาน
CREATE TABLE USERS (
    UserNo CHAR(10) PRIMARY KEY,
    UserName VARCHAR(100),
    UserPassword VARCHAR(10)
);

-- ตารางสินค้า
CREATE TABLE PRODUCT (
    ProductNo CHAR(20) PRIMARY KEY,
    ProductName VARCHAR(100),
    ProductTypeNo CHAR(5),
    CostPrice DECIMAL(10,2),
    SalePrice DECIMAL(10,2),
    QTY INT DEFAULT 0,
    CONSTRAINT fk_product_type FOREIGN KEY (ProductTypeNo)
        REFERENCES PRODUCT_TYPE(ProductTypeNo)
);

-- ตารางการขายหลัก
CREATE TABLE SALE_H (
    SaleNo CHAR(10) PRIMARY KEY,
    SaleDate DATE,
    NetPrice DECIMAL(10,2),
    Status CHAR(2) DEFAULT '01',
    UserNo CHAR(10),
    CONSTRAINT fk_status FOREIGN KEY (Status)
        REFERENCES STATUS(StatusNo),
    CONSTRAINT fk_user FOREIGN KEY (UserNo)
        REFERENCES USERS(UserNo)
);

-- ตารางรายละเอียดการขาย
CREATE TABLE SALE_DETAIL (
    Seq INT IDENTITY(1,1) PRIMARY KEY,
    SaleNo CHAR(10),
    ProductNo CHAR(20),
    SaleQTY INT,
    SalePrice DECIMAL(10,2),
    SumPrice DECIMAL(10,2),
    CONSTRAINT fk_sale FOREIGN KEY (SaleNo)
        REFERENCES SALE_H(SaleNo),
    CONSTRAINT fk_product FOREIGN KEY (ProductNo)
        REFERENCES PRODUCT(ProductNo)
);

-- ตาราง ORDER_H
CREATE TABLE order_h (
    orderNo CHAR(10) PRIMARY KEY,
    orderDate DATETIME,
    supplierNo CHAR(10),
    orderNetPrice DECIMAL(10,2),
    status CHAR(2) DEFAULT '01',
    userNo CHAR(10),
    FOREIGN KEY (supplierNo) REFERENCES supplier(supplierNo),
    FOREIGN KEY (status) REFERENCES status(statusno),
    FOREIGN KEY (userNo) REFERENCES users(userno)
);

-- ตาราง ORDER_DETAIL
CREATE TABLE order_detail (
    orderNo CHAR(10),
    productNo CHAR(20),
    qty INT,
    unitPrice DECIMAL(10,2),
    sumPrice DECIMAL(10,2) GENERATED ALWAYS AS (qty * unitPrice) STORED,
    PRIMARY KEY (orderNo, productNo),
    FOREIGN KEY (orderNo) REFERENCES order_h(orderNo),
    FOREIGN KEY (productNo) REFERENCES product(productNo)
);



-- -----------------------------------
-- INSERT DATA
-- -----------------------------------

-- ตาราง STATUS
INSERT INTO STATUS VALUES ('01','ใช้งาน');
INSERT INTO STATUS VALUES ('02','ยกเลิก');

-- ตาราง PRODUCT_TYPE
INSERT INTO PRODUCT_TYPE VALUES ('10000','หนังสือ');
INSERT INTO PRODUCT_TYPE VALUES ('20000','เครื่องเขียน');
INSERT INTO PRODUCT_TYPE VALUES ('30000','ซีดี/ดีวิดี');
INSERT INTO PRODUCT_TYPE VALUES ('40000','อุปกรณ์ต่อพ่วง');

-- ตาราง USERS
INSERT INTO USERS VALUES ('admin','administrator','1234');
INSERT INTO USERS VALUES ('JohnD','John Doe','1111');
INSERT INTO USERS VALUES ('JaneD','Jane Doe','2222');
INSERT INTO USERS VALUES ('BradP','Brad Pitt','3333');

-- ตาราง PRODUCT
INSERT INTO PRODUCT VALUES ('10101','การวิเคราะห์และออกแบบระบบ','10000',150,200,0);
INSERT INTO PRODUCT VALUES ('20201','ปากกาลูกลื่น','20000',15,20,0);
INSERT INTO PRODUCT VALUES ('20101','สมุดโน้ตคละลาย','20000',20,35,0);
INSERT INTO PRODUCT VALUES ('20102','สมุดโน้ตไม่มีเส้น','20000',25,40,0);
INSERT INTO PRODUCT VALUES ('30101','Iron Man 3','30000',300,450,0);
INSERT INTO PRODUCT VALUES ('20202','ปากกา Whiteboard','20000',10,15,0);
INSERT INTO PRODUCT VALUES ('20203','ดินสอกด','20000',20,25,0);
INSERT INTO PRODUCT VALUES ('30102','พี่มากพระโขนง','30000',150,250,0);
INSERT INTO PRODUCT VALUES ('30103','ETC Bring it Back','30000',100,150,0);
INSERT INTO PRODUCT VALUES ('30104','Justin Beiber','30000',200,250,0);

INSERT INTO PRODUCT (ProductNo,ProductName,CostPrice,SalePrice,QTY)
VALUES ('10104','SQL',150,250,0);

-- ตาราง SALE_H
INSERT INTO SALE_H (SaleNo, SaleDate, UserNo) VALUES ('5610010011','2013-06-12','JohnD');
INSERT INTO SALE_H (SaleNo, SaleDate, UserNo) VALUES ('5610010012','2013-07-13','JohnD');
INSERT INTO SALE_H (SaleNo, SaleDate, UserNo) VALUES ('5610010013','2013-07-13','JohnD');
INSERT INTO SALE_H (SaleNo, SaleDate, UserNo) VALUES ('5610010014','2013-07-20','JaneD');
INSERT INTO SALE_H (SaleNo, SaleDate, UserNo) VALUES ('5610010015','2013-07-20','JaneD');
INSERT INTO SALE_H (SaleNo, SaleDate, UserNo) VALUES ('5610010016','2013-07-20','BradP');
INSERT INTO SALE_H (SaleNo, SaleDate, UserNo) VALUES ('5610010017','2013-08-04','JohnD');
INSERT INTO SALE_H (SaleNo, SaleDate, UserNo) VALUES ('5610010018','2013-08-04','BradP');

-- ตาราง SALE_DETAIL
INSERT INTO SALE_DETAIL (SaleNo, ProductNo, SaleQTY, SalePrice, SumPrice)
SELECT '5610010011','20101',20, p.SalePrice, 20 * p.SalePrice
FROM PRODUCT p WHERE p.ProductNo='20101';

INSERT INTO SALE_DETAIL (SaleNo, ProductNo, SaleQTY, SalePrice, SumPrice)
SELECT '5610010011','20102',10, p.SalePrice, 10 * p.SalePrice
FROM PRODUCT p WHERE p.ProductNo='20102';

INSERT INTO SALE_DETAIL (SaleNo, ProductNo, SaleQTY, SalePrice, SumPrice)
SELECT '5610010011','20201',20, p.SalePrice, 20 * p.SalePrice
FROM PRODUCT p WHERE p.ProductNo='20201';

INSERT INTO SALE_DETAIL (SaleNo, ProductNo, SaleQTY, SalePrice, SumPrice)
SELECT '5610010011','10101',20, p.SalePrice, 20 * p.SalePrice
FROM PRODUCT p WHERE p.ProductNo='10101';

INSERT INTO SALE_DETAIL (SaleNo, ProductNo, SaleQTY, SalePrice, SumPrice)
SELECT '5610010011','30101',2, p.SalePrice, 2 * p.SalePrice
FROM PRODUCT p WHERE p.ProductNo='30101';


-- เพิ่มข้อมูล ตาราง order_h
INSERT INTO order_h (orderNo, orderDate, supplierNo, userNo)
VALUES 
    ('5620020011','2013-06-01 00:00:00','41001','BradP'),
    ('5620020012','2013-06-02 00:00:00','11001','JaneD');

-- เพิ่มข้อมูลตาราง order_detail
INSERT INTO order_detail (orderNo, productNo, qty, unitPrice)
VALUES 
    ('5620020011','20201',100,15),
    ('5620020011','20101',100,20),
    ('5620020011','20102',100,25),
    ('5620020011','20202',100,10),
    ('5620020011','20203',100,20),
    ('5620020012','10101',100,150),
    ('5620020012','30101',20,300),
    ('5620020012','30102',20,150),
    ('5620020012','30103',20,100),
    ('5620020012','30104',20,200);




