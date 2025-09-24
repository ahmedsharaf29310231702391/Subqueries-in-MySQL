select *
from employee_demographics
where employee_id in 
(select employee_id from employee_salary
where dept_id = 1)
;


select first_name, salary, (select avg(salary) from employee_salary)
from employee_salary
 ;


select gender, avg(age), max(age), min(age), count(age)
from employee_demographics
group by gender;


SELECT 
    gender, AVG(max_age), AVG(min_age)
FROM
    (SELECT 
        gender,
            AVG(age) AS avg_age,
            MAX(age) AS max_age,
            MIN(age) AS min_age,
            COUNT(age)
    FROM
        employee_demographics
    GROUP BY gender) AS agg_table
GROUP BY gender
;