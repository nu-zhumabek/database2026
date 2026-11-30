-- 1)
CREATE index actual_departure_idx on flights(actual_departure);

-- 2)
create unique index unique_number1 On flights (flight_no,scheduled_departure);

-- 3)
create index dep_arr_idx on flights(departure_airport_id,arrival_airport_id);

-- 4)
explain analyze
select *
from index_test
where id = 1000;

create index ind on index_test(id);

explain analyze
select *
from index_test
where id = 1000;

-- 5)
explain analyze
select *
from flights
where departure_airport_id= 186 and arrival_airport_id= 154;

-- 6)
create index pass_idx on passengers(passport_number);

create unique index pass1_idx on passengers(passport_number);

insert into passengers
values (203,'Alex','Johnson','2001-05-14','Male','USA','Canada','7382914560-2','2023-08-15','2028-08-15'),
(204,'Emma','Wilson','2002-11-23','Female','UK','Germany','7382914560-2','2024-01-10','2029-01-10');

-- 7)
create index pass3_idx on passengers(first_name,last_name,date_of_birth,country_of_citizenship);

explain analyze
select first_name,last_name
from passengers
where country_of_citizenship = 'Philippines' and EXTRACT(YEAR from date_of_birth) = 1984;

-- 8)
select *
from pg_indexes
where tablename = 'passengers';

-- 9)
drop index pass_idx,pass1_idx,pass3_idx;

create index pass_idx on booking(passenger_id);

explain analyze
select *
from booking
join passengers on booking.passenger_id = passengers.passenger_id;

-- 10)
/* Create a composite index on the booking_flight table using the booking_id and flight_id columns.
 * Write a query that joins booking, booking_flight and flights and returns the flight_no and price for bookings with a
 * price greater than 9000. Check with EXPLAIN ANALYZE which indexes are used in each step of the join. */

create index smth on booking_flight(booking_id,flight_id);

explain analyze
select flight_no,price
from booking b
join booking_flight bf on b.booking_id = bf.booking_id
join flights f on bf.flight_id = f.flight_id
where b.price > 9000
order by price;

-- 11)
create index status_idx on flights(status);

explain analyze
select *
from flights
where status = 'Departed';

explain analyze
select *
from flights
where status = 'Boarding';

-- 12)
create index w_idx on baggage(weight_in_kg);

explain analyze
select *
from baggage
where weight_in_kg > 5;

explain analyze
select *
from baggage
where weight_in_kg > 49;

-- 13)
create index airport_name_idx on airport(airport_name);

explain analyze
select *
from airport
where airport_name LIKE 'A%';

explain analyze
select *
from airport
where airport_name LIKE '%Airport';

-- 14)
create index ct_idx on airport(country,city);

explain analyze
select *
from airport
where country like 'A%';

explain analyze
select *
from airport
where city like 'S%';

explain analyze
select *
from airport
where city = 'Stupino' and country = 'Russia';

-- 15)
create index idx_lower
on passengers(lower(last_name));

explain analyze
select *
from passengers
where lower(last_name) = 'irnis';

explain analyze
select *
from passengers
where last_name = 'Irnis';

-- 16)
create index idx on booking(passenger_id)
include(price);

explain analyze
select price
from booking
where passenger_id = 132;

-- 17)
create unique index code_airline_idx on airline(airline_code);

SELECT airline_code, COUNT(*)
FROM airline
GROUP BY airline_code
HAVING COUNT(*) > 1;
