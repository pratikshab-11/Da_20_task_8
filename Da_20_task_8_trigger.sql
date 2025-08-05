---task_8_trigger___
1---trigger---
create table student_1(id serial primary key,
roll_no int,name varchar,course varchar,email varchar
);

insert into  student_1(roll_no,name,course,email)values
(235,'stud1','bsc','email1@gmail'),
(236,'stud2','bba','email2@gmail'),
(237,'stud3','mba','email3@gmail'),
(238,'stud4','bcom','email5@gmail');
 select * from student_1

create table student_log(id serial primary key,
roll_no_old int,name_old varchar,course_old varchar,email_old varchar
);

create or replace function student_log_trg_func()
returns trigger as $$
begin
 insert into student_log values(roll_no_old,name_old,course_old,email_old);

 return new;

 END;
$$ LANGUAGE plpgsql;
---------------------------------
select * from student_log where id=1

create or replace function student_log_trg_func()
returns trigger as $$
begin
 update student_1 set roll_no=239 where id=2;

 return new;

 END;
$$ LANGUAGE plpgsql;

select * from student_log

-------------------------------------------------
---2nd trigger----

select * from product


CREATE OR REPLACE FUNCTION set_last_updated()
RETURNS TRIGGER AS $$
BEGIN
    NEW.last_updated = now();
	update product set sub_category =0 where category=furniture;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_timestamp
BEFORE UPDATE ON product
FOR EACH ROW
EXECUTE FUNCTION set_last_updated();


-----------------------------------------

--3rd trigger----

select * from sales

CREATE OR REPLACE FUNCTION check_sales_quantity()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.sales_quantity < 0 THEN
        update sales set qty=qty'Stock quantity cannot be negative.'
		where id=new.college_id;

    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER prevent_negative_sales
BEFORE UPDATE OR INSERT ON products
FOR EACH ROW
EXECUTE FUNCTION check_sales_quantity();


-----4th trigger---
select * from orders


CREATE OR REPLACE FUNCTION update_order_total()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE orders
    SET total_amount = (SELECT SUM(price * quantity) FROM order_items WHERE order_id = NEW.order_id)
    WHERE id = NEW.order_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER recalculate_order_total
AFTER  UPDATE ON order_items
FOR EACH ROW
EXECUTE FUNCTION update_order_total();

select * from orders


