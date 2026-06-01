use p4_hr_attrition;
show tables;
select * from p4_hr_attrition_scored;
select * from employees;
-- Q1. What is the overall attrition rate?
Select count(*) as total_employees,
sum(Case When Attrition='Yes' Then 1 Else 0 End) as leavers,
round(sum(Case When Attrition='Yes' Then 1 Else 0 End)*100/count(*),2) as attrition_rate
from employees ;


select * from p4_hr_attrition_scored;
select * from employees;
-- Q2.Which department has the highest attrition rate?
Select Department,count(*) as total_Employees,
sum(Case When Attrition='Yes' Then 1 Else 0 End ) as leavers,
round(sum(Case When Attrition='Yes' Then 1 Else 0 End )*100/count(*),2) as attrition_rate
from employees
group by Department order by attrition_rate desc;


select * from p4_hr_attrition_scored;
select * from employees;
-- Q3. How does working overtime affect attrition?
Select Overtime,count(*) as total_Employees,
sum(Case When Attrition='Yes' Then 1 Else 0 End ) as leavers,
round(sum(Case When Attrition='Yes' Then 1 Else 0 End )*100/count(*),2) as attrition_rate
from employees
group by Overtime order by attrition_rate desc;


select * from p4_hr_attrition_scored;
select * from employees;
-- Q4.Which job roles have the highest attrition rate?
Select JobRole,count(*) as total_Employees,
sum(Case When Attrition='Yes' Then 1 Else 0 End ) as leavers,
round(sum(Case When Attrition='Yes' Then 1 Else 0 End )*100/count(*),2) as attrition_rate
from employees
group by JobRole order by attrition_rate desc limit 5;

select * from p4_hr_attrition_scored;
select * from employees;
-- Q5. Do newer employees leave more than long-tenured ones?
Select Case When YearsAtCompany <=2 Then '0-2 years'
When YearsAtCompany >2 and YearsAtCompany <= 5 Then '3-5 years'
When YearsAtCompany >5 and YearsAtCompany <= 10 Then '6-10 years'
Else '10+ years' End as tenure_bucket,
count(*) as head_counts ,
sum(Case When Attrition='Yes' Then 1 Else 0 End ) as leavers,
round(sum(Case When Attrition='Yes' Then 1 Else 0 End )*100/count(*),2) as attrition_rate
from employees 
group by tenure_bucket order by attrition_rate desc ;


select * from p4_hr_attrition_scored;
select * from employees;
-- Q6. How do departments rank against each other for attrition?
Select Department ,count(*) as total_employees ,
sum(Case When Attrition='Yes' Then 1 Else 0 End ) as leavers,
round(sum(Case When Attrition='Yes' Then 1 Else 0 End )*100/count(*),2) as attrition_rate,
rank() over (order by round(sum(Case When Attrition='Yes' Then 1 Else 0 End )*100/count(*),2) desc) as rank_by_attrition_rate
from employees 
group by Department ;


select * from p4_hr_attrition_scored;
select * from employees;
-- Q7. Which departments have attrition above the company average?
With Cte_1 as (
Select Department ,count(*) as total_employees ,
sum(Case When Attrition='Yes' Then 1 Else 0 End ) as leavers,
round(sum(Case When Attrition='Yes' Then 1 Else 0 End )*100/count(*),2) as attrition_rate
from employees 
group by Department 
),
Cte_2 as (
Select count(*) as total_employees ,
sum(Case When Attrition='Yes' Then 1 Else 0 End ) as leavers,
round(sum(Case When Attrition='Yes' Then 1 Else 0 End )*100/count(*),2) as attrition_rate
from employees 
)

Select 
Cte_1.Department,Cte_1.attrition_rate as Department_Wise_Attrition, 
Cte_2.attrition_rate as Overall_Attrition,
(Cte_1.attrition_rate-Cte_2.attrition_rate) as Diff_from_avg
from Cte_1
Cross Join Cte_2
where Cte_1.attrition_rate>Cte_2.attrition_rate;




select * from p4_hr_attrition_scored;
select * from employees;
-- Q8. Do lower paid employees leave more than higher paid ones?
Select Attrition,
Min(DailyRate) as Min_Rate,
Max(DailyRate) as Max_Rate,
Round(Avg(DailyRate)) as Avg_Rate 
from employees 
Group By Attrition ;


select * from p4_hr_attrition_scored;
select * from employees;
-- Q9.Do employees who haven't been promoted in a long time leave more?
Select YearsSinceLastPromotion ,count(*) as total_employees ,
sum(Case When Attrition='Yes' Then 1 Else 0 End ) as leavers,
round(sum(Case When Attrition='Yes' Then 1 Else 0 End )*100/count(*),2) as attrition_rate
from employees 
group by YearsSinceLastPromotion order by YearsSinceLastPromotion asc ;



select * from p4_hr_attrition_scored;
select * from employees;
-- Q10. Do less satisfied employees leave more?
Select JobSatisfaction ,count(*) as total_employees ,
sum(Case When Attrition='Yes' Then 1 Else 0 End ) as leavers,
round(sum(Case When Attrition='Yes' Then 1 Else 0 End )*100/count(*),2) as attrition_rate
from employees 
group by JobSatisfaction order by JobSatisfaction asc ;



ALTER TABLE employees ADD COLUMN emp_id INT AUTO_INCREMENT PRIMARY KEY;
ALTER TABLE p4_hr_attrition_scored ADD COLUMN emp_id INT AUTO_INCREMENT PRIMARY KEY;
select * from p4_hr_attrition_scored;
select * from employees;
DESCRIBE employees;
-- Q11. Who are the top 20 employees most likely to leave?
Select 
c.Department,c.Attrition_Probability,c.Risk_Tier,s.JobRole,s.YearsAtCompany from p4_hr_attrition_scored as c 
left join employees as s 
on c.emp_id=s.emp_id
where c.Risk_Tier ='High Risk' 
order by Attrition_Probability desc Limit 20;
