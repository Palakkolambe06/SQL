-- starts a new transaction 
-- TCL Commands
/* begin;
--or
START TRANSACTION -- To execute multiple statements as a single transaction, we must explicitly start teh transaction.
COMMIT - Save all teh changes made during transaction .
ROLLBACK - Undoes allc hanges made during transaction .
SAVEPOINT - Sets a savepoint within a transaction to rollback to later.
ROLLBACK TO SAVEPOINT - Rolls back to a specific savepointwithout affecting earlier changes.
*/

create database TCL;
use TCL;

CREATE TABLE orders (
order_id INT PRIMARY KEY,
customer_name VARCHAR(100),
status VARCHAR(50)
);

desc orders;

-- start the transaction --
set autocommit = 0; /* In mysql autocommit mode is enabled by default means whenever we execute any sql statement is automatically commited.
so in each such cases succeded transactions are aumatically commited , 
to disable the auto commit mode we are using this also we can not disable the auto commit mode of DDL commands. 
In many DBMS it is disabled byt default. */
-- start transaction --

BEGIN;

INSERT INTO orders VALUES(101, "Geet", "Pending");
INSERT INTO orders VALUES(102, "Bob", "Pending");

-- truncate table orders --

select * from orders;
rollback;
commit;

-- for commit -- 
INSERT INTO orders VALUES(101 , "Alice", "Pending ");
INSERT INTO orders VALUES(102 , "Bob", "Pending ");
select * from orders ;
commit;

update orders set customer_name = 'Raj' where order_id = 102;
rollback;

INSERT INTO orders VALUES(103 , "Naina", "Pending ");
INSERT INTO orders VALUES(104 , "Neha", "Pending ");
SAVEPOINT sp1;
select * from orders;

-- step - 2: Update one order --
update orders SET status = 'Shipped' WHERE order_id = 102;
SAVEPOINT sp2;
ROLLBACK to SAVEPOINT sp1;

-- step - 3 - Delete anotehr order
DELETE from orders WHERE order_id = 102;
savepoint sp3;

-- We want to undo the delete but leep teh update 
rollback to sp1;
rollback;
select * from orders ;

-- now commit the restart 
commit; 
rollback;

select * from orders; 











 