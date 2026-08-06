/*
 * Problem ID: 1070
 * Title: Product Sales Analysis III
 * Difficulty: Medium
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/product-sales-analysis-iii/
 * Language: MySQL
 * Submission Date: 2026-08-06T13:42:25.188Z
 */

# Write your MySQL query statement below
SELECT
    s.product_id,
    f.first_year,
    s.quantity,
    s.price
FROM Sales s
JOIN (
    SELECT
        product_id,
        MIN(year) AS first_year
    FROM Sales
    GROUP BY product_id
) f
ON s.product_id = f.product_id
AND s.year = f.first_year;