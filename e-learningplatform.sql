create database if not exists online_learning_platform;
use online_learning_platform;
create table learners(
learner_id int primary key,
full_name varchar(100),
country varchar(50));

create table courses(
course_id int primary key,
course_name varchar(100),
category varchar(50),
unit_price decimal(10,2));

create table purchases(
purchase_id int primary key,
learner_id int,
course_id int,
FOREIGN KEY (learner_id) REFERENCES learners(learner_id),
FOREIGN KEY (course_id) REFERENCES courses(course_id),
quantity int,
purchase_date date);

use online_learning_platform;

insert into learners(learner_id , full_name, country)
values 
(1, 'Alice Johnson', 'USA'),
(2, 'Ravi Kumar', 'India'),
(3, 'Chen Wei', 'China'),
(4, 'Maria Garcia', 'Spain'),
(5, 'John Smith', 'UK'),
(6, 'Fatima Noor', 'UAE'),
(7, 'Liam Brown', 'Australia'),
(8, 'Sophia Lee', 'Singapore'),
(9, 'Kishore Ram', 'India'),
(10, 'Chole Nilmeda', 'Japan'),
(11, 'Aloysius Ong', 'Germany'),
(12, 'Jeffrey Siow', 'Netherland');


insert into courses(course_id,course_name,category,unit_price)
values
(101, 'SQL for Beginners', 'Data', 50.00),
(102, 'Advanced Python', 'Programming', 75.00),
(103, 'Power BI Dashboarding', 'Data', 60.00),
(104, 'Digital Marketing', 'Marketing', 40.00),
(105, 'Machine Learning Basics', 'AI', 90.00),
(106, 'Excel for Business', 'Productivity', 30.00),
(107, 'Graphic Designing', 'Designing',45.00),
(108, 'Java', 'Programming', 80.00),
(109, 'Content Writing', 'Creative', 35.00),
(110, 'Montessory Teaching' , 'Teaching', 50.00);

insert into purchases(purchase_id,learner_id,course_id,quantity,purchase_date)
values
(1001, 1, 101, 1, '2025-01-10'),
(1002, 2, 102, 1, '2025-01-12'),
(1003, 3, 103, 2, '2025-02-05'),
(1004, 4, 104, 1, '2025-02-10'),
(1005, 5, 105, 1, '2025-03-01'),
(1006, 6, 101, 3, '2025-03-05'),
(1007, 7, 106, 2, '2025-03-15'),
(1008, 8, 103, 1, '2025-04-02'),
(1009, 2, 105, 1, '2025-04-10'),
(1010, 3, 102, 2, '2025-04-12'),
(1011, 1, 106, 1, '2025-05-01'),
(1012, 4, 101, 2, '2025-05-03'),
(1013, 5, 103, 1, '2025-05-10'),
(1014, 6, 104, 2, '2025-06-01'),
(1015, 7, 105, 1, '2025-06-05'),
(1016, 8, 102, 1, '2025-06-10'),
(1017, 9, 110, 1, '2025-06-18'),
(1018, 10, 107, 2, '2025-06-25'),
(1019, 11, 109, 2, '2025-07-03'),
(1020, 12, 108, 3, '2025-07-12'),
(1021, 9, 103, 1, '2025-07-18');

use online_learning_platform;

-- COMBINE LEARNERS,COURSES AND PURCHASES DATA--

select l.full_name as learner_name,
c.course_name,
c.category,
p.quantity,
Round(p.quantity*c.unit_price,2) as total_amount,
p.purchase_date
from purchases p
join learners l on l.learner_id=p.learner_id
join courses c on c.course_id=p.course_id
order by total_amount desc;

-- USING LEFTJOIN--

SELECT 
    l.full_name AS learner_name,
    c.course_name,
    c.category,
    p.quantity,
    ROUND(p.quantity * c.unit_price, 2) AS total_amount,
    p.purchase_date
FROM learners l
LEFT JOIN purchases p 
    ON l.learner_id = p.learner_id
LEFT JOIN courses c 
    ON p.course_id = c.course_id
ORDER BY total_amount DESC;

-- USING RIGHT JOIN--

SELECT 
    l.full_name AS learner_name,
    c.course_name,
    c.category,
    p.quantity,
    ROUND(p.quantity * c.unit_price, 2) AS total_amount,
    p.purchase_date
FROM purchases p
RIGHT JOIN courses c 
    ON p.course_id = c.course_id
LEFT JOIN learners l 
    ON p.learner_id = l.learner_id
ORDER BY total_amount DESC;

-- DISPLAT EACH LEARNERS TOTAL SPENDING ALONG WITH THEIR COUNTRY--

select l.full_name as learner_name,
l.country,
round(sum(p.quantity*c.unit_price),2) as total_spending
from learners l
join purchases p on l.learner_id=p.learner_id
join courses c on c.course_id=p.course_id
group by l.full_name,l.country
order by total_spending desc;

-- TOP 3 MOST PURCHASED COURSES BASED ON TOTAL QUANTITY SOLD--

select course_name,
sum(p.quantity) as total_quantity_sold
from courses c
join purchases p on p.course_id=c.course_id
group by c.course_name
order by total_quantity_sold desc
limit 3;

-- EACH COURSE CATEGORY TOTAL REVENUE AND NUMBER OF UNIQUE LEARNERS WHO PURCHASED FROM THAT CATEGORY--

select c.category,
round(sum(p.quantity*c.unit_price),2) as total_revenue,
count(distinct l.learner_id) as unique_learners
from learners l
join purchases p on p.learner_id=l.learner_id
join courses c on c.course_id=p.course_id
group by c.category
order by total_revenue desc;

-- LEARNERS PURCHASED FROM MORE THAN ONE CATEGORY--

select l.full_name as learner_name,
count(distinct c.category) as category_count
from learners l
join purchases p on l.learner_id=p.learner_id
join courses c on c.course_id=p.course_id
group by full_name
having count(distinct c.category) >1;

-- COURSES THST HSVE NOT BEEN PURCHASED--

select c.course_name,
c.category
from courses c
left join purchases p on p.course_id=c.course_id
where p.purchase_id is null;

use online_learning_platform;

-- HIGH REVENUE COURSE--
 
SELECT 
    c.course_name,
    ROUND(SUM(p.quantity * c.unit_price), 2) AS revenue
FROM purchases p
JOIN courses c ON p.course_id = c.course_id
GROUP BY c.course_name
ORDER BY revenue DESC
LIMIT 1;
  
--   COUNTRY WITH THEIR REVENUE--

  SELECT 
    l.country,
    ROUND(SUM(p.quantity * c.unit_price), 2) AS revenue
FROM purchases p
JOIN learners l ON p.learner_id = l.learner_id
JOIN courses c ON p.course_id = c.course_id
GROUP BY l.country
ORDER BY revenue DESC;

-- COURSES SOLD WITH THEIR LOW TO HIGH COUNT--

SELECT 
    c.course_name,
    ifnull(SUM(p.quantity), 0) AS total_sold
FROM courses c
LEFT JOIN purchases p ON c.course_id = p.course_id
GROUP BY c.course_name
ORDER BY total_sold ASC;

-- PEAK MONTH SALES--

SELECT 
    DATE_FORMAT(p.purchase_date, '%Y-%m') AS month,
    SUM(p.quantity) AS total_sales
FROM purchases p
GROUP BY month
ORDER BY total_sales desc
LIMIT 1;
  
  
