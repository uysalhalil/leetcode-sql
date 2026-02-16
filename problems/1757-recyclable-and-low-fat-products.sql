-- Write your PostgreSQL query statement below
-- Problem: 1757 Recyclable and Low Fat Products 
-- Difficulty: Easy 
-- studysets: top-sql-50 
-- URL: https://leetcode.com/problems/recyclable-and-low-fat-products/ 
-- Tags: filtering, basic-select 
select
    product_id
from
    Products
where
    low_fats = 'Y'
    and recyclable = 'Y'