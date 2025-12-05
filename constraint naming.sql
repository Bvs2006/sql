create table employee(
    id number,
    name VARCHAR2(40) not null,
    mail VARCHAR2(50),
    age number,
    constraint emp PRIMARY KEY(id),
    constraint email unique(mail),
    constraint age check(age>18)
);
select constraint_name,constraint_type
from USER_CONSTRAINTS
where table_name='EMPLOYEE';