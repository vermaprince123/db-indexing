use orderdb;
show tables;

#run this multiple times to create entery in table
INSERT INTO orders(customer_id,status,amount,created_at)
SELECT
FLOOR(RAND()*100000),
IF(RAND()>0.5,'PAID','PENDING'),
RAND()*5000,
NOW() - INTERVAL FLOOR(RAND()*365) DAY
FROM information_schema.tables t1
CROSS JOIN information_schema.tables t2;


SELECT count(*) from orders o ;

#show all index
SHOW INDEX FROM orders;

#drop current index
DROP INDEX idx_orders_status_created_at_1 ON orders;
DROP INDEX idx_orders_status_created_at ON orders;
DROP INDEX idx_customer_id ON orders;


#create single column index
CREATE INDEX idx_customer_id_2 ON orders(customer_id);
CREATE INDEX idx_status_2 ON orders(status);
CREATE INDEX idx_created_at_2 ON orders(created_at);

#create composite column
CREATE INDEX idx_orders_status_created_at_1 ON orders(status, created_at);



ANALYZE TABLE orders;


#check result
EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE status='PAID'
AND created_at < '2025-01-31 00:00:00';




