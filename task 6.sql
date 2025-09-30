mysql> create table sales(order_id int,order_date date,amount int,product_id int,revenue int,month varchar(45),year int);
Query OK, 0 rows affected (0.10 sec)

mysql> insert into sales values(1,"1-5-25",2000,101,500,"jan",2025);
Query OK, 1 row affected (0.03 sec)

mysql> insert into sales values(2,"2-5-25",3000,102,40,"feb",2022);
Query OK, 1 row affected (0.02 sec)

mysql> insert into sales values(3,"3-5-25",45000,103,300,"july",2026);
Query OK, 1 row affected (0.02 sec)

mysql> insert into sales values(4,"4-5-25",4000,104,200,"june",2020);
Query OK, 1 row affected (0.01 sec)

mysql> select * from sales;
+----------+------------+--------+------------+---------+-------+------+
| order_id | order_date | amount | product_id | revenue | month | year |
+----------+------------+--------+------------+---------+-------+------+
|        1 | 0001-05-25 |   2000 |        101 |     500 | jan   | 2025 |
|        2 | 0002-05-25 |   3000 |        102 |      40 | feb   | 2022 |
|        3 | 0003-05-25 |  45000 |        103 |     300 | july  | 2026 |
|        4 | 0004-05-25 |   4000 |        104 |     200 | june  | 2020 |
+----------+------------+--------+------------+---------+-------+------+
4 rows in set (0.00 sec)

mysql> select month
    -> from sales;
+-------+
| month |
+-------+
| jan   |
| feb   |
| july  |
| june  |
+-------+
4 rows in set (0.00 sec)
mysql> select order_id,order_date,EXTRACT(month from order_date) as month
    -> from sales;
+----------+------------+-------+
| order_id | order_date | month |
+----------+------------+-------+
|        1 | 0001-05-25 |     5 |
|        2 | 0002-05-25 |     5 |
|        3 | 0003-05-25 |     5 |
|        4 | 0004-05-25 |     5 |
+----------+------------+-------+
4 rows in set (0.01 sec)

mysql> select year
    -> from sales
    -> group by year;
+------+
| year |
+------+
| 2020 |
| 2022 |
| 2025 |
| 2026 |
+------+
4 rows in set (0.01 sec)

mysql> select sum(revenue)
    -> from sales;
+--------------+
| sum(revenue) |
+--------------+
|         1040 |
+--------------+
1 row in set (0.01 sec)
mysql> select COUNT(DISTINCT order_id)
    -> from sales;
+--------------------------+
| COUNT(DISTINCT order_id) |
+--------------------------+
|                        4 |
+--------------------------+
1 row in set (0.00 sec)

mysql> select revenue
    -> from sales
    -> order by revenue;
+---------+
| revenue |
+---------+
|      40 |
|     200 |
|     300 |
|     500 |
+---------+
4 rows in set (0.00 sec)

mysql> SELECT product_id, SUM(amount) AS total_sales
    -> FROM sales
    -> GROUP BY product_id;
+------------+-------------+
| product_id | total_sales |
+------------+-------------+
|        101 |        2000 |
|        102 |        3000 |
|        103 |       45000 |
|        104 |        4000 |
+------------+-------------+
4 rows in set (0.00 sec)

mysql> SELECT product_id, SUM(amount) AS total_sales
    -> FROM sales
    -> GROUP BY amount;
+------------+-------------+
| product_id | total_sales |
+------------+-------------+
|        101 |        2000 |
|        102 |        3000 |
|        104 |        4000 |
|        103 |       45000 |
+------------+-------------+
4 rows in set (0.00 sec)

mysql> select * from sales
    -> limit 3;
+----------+------------+--------+------------+---------+-------+------+
| order_id | order_date | amount | product_id | revenue | month | year |
+----------+------------+--------+------------+---------+-------+------+
|        1 | 0001-05-25 |   2000 |        101 |     500 | jan   | 2025 |
|        2 | 0002-05-25 |   3000 |        102 |      40 | feb   | 2022 |
|        3 | 0003-05-25 |  45000 |        103 |     300 | july  | 2026 |
+----------+------------+--------+------------+---------+-------+------+
3 rows in set (0.00 sec)