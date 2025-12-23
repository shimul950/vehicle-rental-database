
create table users(
    user_id serial primary key,
    user_name varchar(100),
    email varchar(100) unique,
    phone varchar(20),
    role varchar(10) not null
);


create table vehicles(
  vehicle_id serial primary key,
  vehicle_name varchar(100) not null,
  type varchar(50) not null,
  model varchar(50),
  reg_num varchar(50) unique not null,
  rental_price numeric(10,2) not null,
  status varchar(20) not null
);



create table bookings (
    booking_id serial primary key,
    user_id int not null,
    vehicle_id int not null,
    start_date date not null,
    end_date date not null,
    status varchar(20) not null,
    total_cost numeric(10,2) not null
);



---------------inner join

select booking_id, user_name, vehicle_name, start_date, end_date, total_cost from bookings 
  inner join users on bookings.user_id = users.user_id 
  inner join vehicles on bookings.vehicle_id = vehicles.vehicle_id;

------------------exists
select *
from vehicles 
where not exists (
    select booking_id 
    from bookings
    where bookings.vehicle_id = vehicles.vehicle_id 
);

--------------------------where and select
select * 
from vehicles
where status ='available' and type = 'car';

------------group by and having

select vehicle_id,count(*)
from bookings
group by vehicle_id
having count(*) > 2 ;




  


