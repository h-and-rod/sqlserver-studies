create database temporal

create table carInventory
(
    id integer primary key identity,
    year integer,
    brand varchar(40),
    model varchar(40),
    color varchar(12),
    mileage integer,
    inStock bit not null default 1,
    -- makes the table temporal
    SysStartTime datetime2 generated always as row start not null, -- Creates a column named SysStartTime that automatically records the start of the record's validity
    SysEndTime datetime2 generated always as row end not null, -- Does something similar, but for the end of validity
    period for system_time (SysStartTime, SysEndTime) -- Informs the DBMS to track the time
)  
with( -- makes the DBMS use a temporal table for greater efficiency
    SYSTEM_VERSIONING = ON (history_table = dbo.carInventoryHistory)
);

-- Populate the table

insert into carInventory (year, brand, model, color, mileage)
values (2020, 'GM', 'Corvette', 'Yellow', 5559);

insert into carInventory (year, brand, model, color, mileage)
values (1986, 'Shelby', 'Cobra', 'Blue', 75559);

insert into carInventory (year, brand, model, color, mileage)
values (2012, 'Ford', 'Ka', 'Yellow', 34256);

insert into carInventory (year, brand, model, color, mileage)
values (2004, 'Fiat', 'Uno with ladder', 'White', 98878);

select * from carInventory

-- update a value
update carInventory set mileage = 20000 where id = 3

select * from carInventory

-- show the table with all versions
select * from carInventory for system_time all

-- delete a value and show the history of records with id 3
delete from carInventory where id = 1
select * from carInventory
for system_time all
where id = 3

-- to compare the selects
select * from carInventory
select * from dbo.carInventoryHistory

-- allows dropping the table when versioned
alter table carInventory set (SYSTEM_VERSIONING = off);
drop table carInventory;
