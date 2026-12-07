create database `upi transactions`;
use `upi transactions`;

select * from upi_transactions;

describe upi_transactions;

-- Total Transactions
select 
    round(sum(amount_inr))  as `total transactions` 
from upi_transactions;

-- Top 3 UPI apps By transactions
select upi_app,
     round(sum(amount_inr)) as `total transactions by UPI`
 from upi_transactions 
 group by upi_app order by `total transactions by UPI` limit 3;

-- Banks wise total transactions
select
 bank_name,
     round(sum(amount_inr))  as `total transactions by UPI`
 from upi_transactions group by bank_name order by `total transactions by UPI`;

-- Total transactions status
select status,
     round(count(Status)) as count 
from upi_transactions group by status;

-- most used upi app
select 
upi_app,
    round(sum(amount_inr)) as Amount 
from upi_transactions group by upi_app limit 1;

-- avg cashback for payment mode
select
     payment_mode,
     round(avg(cashback_inr),2)as `avg cashback`
from upi_transactions group by payment_mode;

-- What are the overall KPIs: total transactions, total successful value, average ticket size, success rate and unique customers?
select count(*) as total_transactions,
       round(sum(case when status = "Success" then amount_inr end) )as total_succ_val,
        round(avg(case when status = "Success" then amount_inr end) )as total_avg_tickets,
       round(100.0 * sum(status="Success")/count(*),2 ) as Succ_rate,
        count(distinct customer_id) as uni_cus
 from upi_transactions;
 
 -- How are transactions split by status (Success, Failed, Pending, Refunded), by count, percentage and amount?
 
 select status,
     count(*)as total_tran,
     round(sum(amount_inr)) as amt_sta,
             round(100.0 * count(*) / sum(count(*)) over (), 2) as pct_of_total
	from upi_transactions group by status;
    
-- Which UPI app has the biggest market share by volume and by value?
select upi_app,
count(*) as tras_count,
    round(sum(amount_inr)) as amt_by_UPi ,
    round(100.0 * sum(amount_inr) / sum(sum(amount_inr)) over(),2) as perc_Share
from upi_transactions group by upi_app;

-- Who are the top 10 merchants by successful transaction value?
select merchant_name , merchant_category,
		count(*) as total_tnx,
       round(sum(amount_inr)) as amt_by_mrcht,
       round(avg(amount_inr)) as avg_amt_mrcht
from upi_transactions
where status = "Success"
 group by merchant_name,merchant_category
 order by amt_by_mrcht desc limit 10;
 
 
 -- Which merchant category earns the most successful value in each state?
 
 with state as (
    select 
    state,merchant_category,
    round(sum(amount_inr)) as amt,
    dense_rank()  over(partition by(state)order by round(sum(amount_inr)) desc) as rnk
    from upi_transactions group by state,merchant_category
 )
 
 select state,merchant_category,amt,rnk from state where rnk=1;

 
-- Rank the UPI apps by total successful value.

 select upi_app,
   round(sum(case when status="Success" then amount_inr else 0 end)) as valu,
   rank() over(order by round(sum(case when status="Success" then amount_inr else 0 end))  desc) as rnks
from upi_transactions group by upi_app
