-- Databricks notebook source
--- create Streaming Table
create or refresh streaming table st_orders
as
select * from stream(samples.tpch.orders)

-- COMMAND ----------

-- Create MV
create or replace materialized view agg_orders
as

Select 
count(o_orderkey) as cnt_orders,
o_orderstatus
from LIVE.st_orders
group by o_orderstatus
