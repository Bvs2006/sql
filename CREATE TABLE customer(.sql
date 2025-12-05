CREATE TABLE customer(
    c_id NUMBER PRIMARY KEY,
    c_name VARCHAR2(50),
    email VARCHAR2(100)
);
select * from customer;
INSERT INTO customer VALUES (1, 'Alice', 'alice@gmail.com');
INSERT INTO customer VALUES (2, 'Bob', 'bob@gmail.com');
INSERT INTO customer VALUES (3, 'Charlie', 'charlie@gmail.com');
INSERT INTO customer VALUES (4, 'Diana', 'diana@gmail.com');
CREATE TABLE product (
    p_id NUMBER PRIMARY KEY,
    p_name VARCHAR2(50),
    price NUMBER
);
select * from product;
INSERT INTO product VALUES (1, 'Laptop', 20000);
INSERT INTO product VALUES (2, 'Tablet', 8000);
INSERT INTO product VALUES (3, 'Mouse', 1000);
INSERT INTO product VALUES (4, 'Keyboard', 3000);

CREATE TABLE ordered (
    ord_id NUMBER PRIMARY KEY,
    customer_id NUMBER REFERENCES customer(c_id),
    product_id NUMBER REFERENCES product(p_id),
    quantity NUMBER
);

select * from ORDERED;

INSERT INTO ordered VALUES (101, 1, 1, 1);
INSERT INTO ordered VALUES (102, 2, 2, 1);
INSERT INTO ordered VALUES (103, 3, 3, 5);
INSERT INTO ordered VALUES (109, 4, 4, 1);


create table invoices(
    inv_id varchar2(12) primary key,
    order_id number REFERENCES ordered(ord_id),
    invoice_date date default current_date,
    total_amount number not null
);

create SEQUENCE inv_seq start with 1 INCREMENT by 1;
drop SEQUENCE inv_seq;
create or replace function getinvoiceid return VARCHAR2
is 
BEGIN

return 'INV-' || lpad(inv_seq.NEXTVAL,5,0);

end;
/


CREATE OR REPLACE TRIGGER inv_generator
AFTER INSERT ON ordered
FOR EACH ROW
DECLARE
    v_price NUMBER;
BEGIN
    SELECT price INTO v_price FROM product WHERE p_id = :new.product_id;

    INSERT INTO invoices (inv_id, order_id, total_amount)
    VALUES (
        getinvoiceid(),
        :new.ord_id,
        :new.quantity * v_price
    );
END;
/
insert into ordered values(106,2,4,10);
insert into ordered values(107,3,2,90);
select * from  invoices;
create view customersordcount as
    select c.c_name,count(*) as order_cnt from customer c join ordered o on c.c_id=o.customer_id
    group by c_id,c_name;

select * from customersordcount;
