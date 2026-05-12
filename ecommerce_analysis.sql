-- Q1.Revenue by membership 

select membership_type,count(*) as total_customers, round(sum(total_spend),1) as total_revenue, round(avg(total_spend),1) as avg_spend, round(avg(items_purchased),1) as avg_items
from  customers
group by membership_type
order by total_revenue desc;

-- finding: gold members generate 3 times more revenue than bronze despite of similar customer count  highest revenue so far
-- action: prioritise gold retention over acquisition losing one gold customer costs more than losing 3 bronze

-- Q2. City performance

select city, count(*) as total_customers, round(avg(total_spend),1) as avg_spend, round(avg(average_rating),1) as avg_rating, 
sum(case when satisfaction_level = 'Satisfied' then 1 else 0 end) as satisfied, sum(case when satisfaction_level = 'Unsatisfied' then 1 else 0 end) as unsatisfied
from customers
group by city
order by avg_spend desc;

-- finding: san francisco and new york have highest avg spend and all customers satisfied. miami and chicago have 0 satisfied and 8 unsatisfied each with lowest ratings.
-- action:  prioritise retention for sf and ny. find out if any service quality issues in miami and chicago.


-- Q3. Inactive and unsatisfied customers

select customer_id, membership_type, total_spend, days_since_last_purchase, satisfaction_level from customers 
where days_since_last_purchase > 40 and satisfaction_level = 'Unsatisfied'
order by days_since_last_purchase desc;

-- finding: 07 customers inactive 40+ days and unsatisfied, mostly silver and bronze members
-- action: Engagement campaign with personalised offers before they leave permanently

-- Q4. churn risk classification

select customer_id, membership_type, days_since_last_purchase, 
satisfaction_level,
case when days_since_last_purchase > 40 and satisfaction_level = 'Unsatisfied' then 'High Risk' 
when days_since_last_purchase > 30 and satisfaction_level = 'Neutral'then 'Medium Risk' else 'Low Risk' end as churn_risk
from customers
order by days_since_last_purchase desc;

-- finding: out of 150 customers, 07 are high risk, 0 medium risk, 43 are low risk
-- action: high risk gets immediate outreach


-- Q5. Top 3 spenders per city

with ranked as(
select customer_id, city, membership_type, total_spend,
rank() over(partition by city order by total_spend desc) as city_rank
from customers)

select * from ranked
where city_rank <= 3
order by city, city_rank;

-- finding: gold members having top 3 in sf and ny with highest spend. chicago and houston top 3 are all bronze these cities have no gold members at all
-- action: sf and ny need more solid retention. chicago and houston need gold tier acquisition strategy to grow revenue 

-- Q6. Customers spending above their city average

with avg_spend as(
select customer_id, city, total_spend, 
avg(total_spend) OVER (partition by city) as city_avg_spend from customers)

select *, round(total_spend - city_avg_spend, 1) as above_avg_by
from avg_spend
where total_spend > city_avg_spend
order by total_spend desc;

-- finding: san francisco has the most customers spending above city average 
-- action: sf is the strongest market so prioritise for premium product launches and campaigns

-- Q7. Which age group spends the most?

with age_groups as( select *,
case when age between 18 and 25 then '18-25' 
when age between 26 and 30 then '26-30' 
when age between 31 and 35 then '31-35' 
when age between 36 and 40 then '36-40' 
else '41+' 
end as age_group 
from customers)
select age_group, count(*) as total_customer,
round(avg(total_spend),1) as avg_spend
from age_groups
group by age_group
order by age_group asc, avg_spend desc;


-- finding: 26-30 age group has highest avg spend.. followed by 31-35 and 36-40 has lowest spend.
-- action:  target 26-30 segment this is the highest value age group 
