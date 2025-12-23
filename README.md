# SQL Practice Projects

This repository contains **4 SQL queries and exercises** designed to improve understanding of **relational database concepts**. The queries demonstrate practical usage of common SQL operations including:

> **JOIN**: Combining data from multiple tables to extract meaningful information.  
> **NOT EXISTS**: Identifying records that do not have related entries in another table.  
> **WHERE**: Filtering records based on specific conditions.  
> **GROUP BY, HAVING**: Aggregating data and applying conditions to aggregated results.  

---

## Solutions to 4 Problems

### **Problem 1:** Retrieve booking information along with customer name and vehicle name
### **Problem 2:** Find all vehicles that have never been booked using NOT EXISTS
### **Problem 3:** Retrieve all available vehicles of a specific type (e.g., cars)
### **Problem 3:** Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings


```sql
------------problem 1
select booking_id, user_name, vehicle_name, start_date, end_date, total_cost 
from bookings 
inner join users on bookings.user_id = users.user_id 
inner join vehicles on bookings.vehicle_id = vehicles.vehicle_id;

-----------problem 2
select *
from vehicles 
where not exists (
    select booking_id 
    from bookings
    where bookings.vehicle_id = vehicles.vehicle_id 
);

-----------problem 3

select * 
from vehicles
where status ='available' and type = 'car';

----------problem 4
select vehicle_id,count(*)
from bookings
group by vehicle_id
having count(*) > 2 ;


        
