create database ss06_bt4;
use ss06_bt4;

create database hotel_report;
use hotel_report;

create table bookings (
    booking_id int primary key auto_increment,
    hotel_id int not null,
    user_id int not null,
    status varchar(20) not null,
    total_price decimal(12,2) not null,
    booking_date date
);

insert into bookings (hotel_id, user_id, status, total_price, booking_date)
values

-- hotel 1
(1, 101, 'completed', 3500000, '2025-01-01'),
(1, 102, 'completed', 4200000, '2025-01-02'),
(1, 103, 'completed', 3900000, '2025-01-03'),
(1, 104, 'completed', 4100000, '2025-01-04'),
(1, 105, 'completed', 3600000, '2025-01-05'),
(1, 106, 'completed', 3700000, '2025-01-06'),
(1, 107, 'completed', 4500000, '2025-01-07'),
(1, 108, 'completed', 4300000, '2025-01-08'),
(1, 109, 'completed', 4000000, '2025-01-09'),
(1, 110, 'completed', 3900000, '2025-01-10'),

-- hotel 2
(2, 201, 'completed', 1500000, '2025-01-01'),
(2, 202, 'completed', 1700000, '2025-01-02'),
(2, 203, 'completed', 1800000, '2025-01-03'),
(2, 204, 'completed', 1600000, '2025-01-04'),
(2, 205, 'completed', 1400000, '2025-01-05'),
(2, 206, 'cancelled', 5000000, '2025-01-06'),
(2, 207, 'pending', 4500000, '2025-01-07'),

-- hotel 3
(3, 301, 'completed', 3200000, '2025-01-01'),
(3, 302, 'completed', 3300000, '2025-01-02'),
(3, 303, 'completed', 3100000, '2025-01-03'),
(3, 304, 'completed', 3400000, '2025-01-04'),
(3, 305, 'completed', 3500000, '2025-01-05'),
(3, 306, 'cancelled', 3600000, '2025-01-06'),
(3, 307, 'failed', 3700000, '2025-01-07');
	-- c1
select hotel_id,
       count(*) as total_orders,
       avg(total_price) as avg_revenue
from bookings
group by hotel_id
having count(case
                 when status = 'completed' then 1
             end) >= 5
and avg(case
            when status = 'completed' then total_price
        end) > 3000000;
        -- c2
select hotel_id,
       count(*) as total_completed_orders,
       avg(total_price) as avg_revenue
from bookings
where status = 'completed'
group by hotel_id
having count(*) >= 5
and avg(total_price) > 3000000;