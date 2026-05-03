-- ============================================================
-- Assignment A3 - HiveQL Flight Information System
-- Parts: a, b, c, d
-- ============================================================

-- START HADOOP (run in terminal before hive)
-- $ start-dfs.sh
-- $ start-yarn.sh
-- $ jps
-- $ hive

-- ============================================================
-- (a) Creating, Dropping, and Altering Database Tables
-- ============================================================

create database mydb2;
show databases;
use mydb2;

-- Create table
create table flight(fno int, year int, dest varchar(10), delay float);

-- Alter - rename
alter table flight rename to air_flight;

-- Alter - add column
alter table air_flight add columns(source varchar(10));

-- Describe
desc air_flight;

-- Drop
drop table air_flight;

-- ============================================================
-- (b) Creating an External Hive Table
-- ============================================================

-- Run in terminal first:
-- $ exit;
-- $ hdfs dfs -mkdir /HiveDirectory
-- $ hive
-- $ use mydb2;

create external table emplist(Id int, Name string, Salary float)
row format delimited
fields terminated by ','
location '/HiveDirectory';

select * from emplist;

-- ============================================================
-- (c) Load Data, Insert Values, Join Tables
-- ============================================================

-- Create flight table
create table flight(fno int, year int, dest varchar(10), delay float)
row format delimited
fields terminated by ','
lines terminated by '\n'
stored as textfile;

-- Insert values
insert into flight values(123, 2009, 'mumbai', 30.6);
insert into flight values(124, 2008, 'pune', 50.6);
select * from flight;

-- Create f.txt in terminal first:
-- $ exit;
-- $ cat > /home/manas/f.txt << 'EOF'
-- 923,2009,navi mumbai,60.0
-- 156,2009,kolhapur,78.0
-- 112,2009,pune,0.0
-- 322,2008,nagpur,90.0
-- 132,2008,aurangabad,67.0
-- EOF
-- $ hive
-- $ use mydb2;

-- Load from file
load data local inpath '/home/manas/f.txt' overwrite into table flight;
select * from flight;

-- Create second table for join
create table nflight(fno int, year int, source varchar(10))
row format delimited
fields terminated by ','
lines terminated by '\n'
stored as textfile;

insert into nflight values(923, 2009, 'pune');
select * from nflight;

-- JOIN query
select a.fno, a.year, a.dest, a.delay, b.source
from flight a join nflight b
on (a.fno = b.fno);

-- ============================================================
-- (d) Create Index on Flight Information Table
-- ============================================================

create index flight_index on table flight(fno)
as 'org.apache.hadoop.hive.ql.index.compact.CompactIndexHandler'
WITH DEFERRED REBUILD;

show tables;
