/*
 * Problem ID: 1251
 * Title: Average Selling Price
 * Difficulty: Easy
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/average-selling-price/
 * Language: MySQL
 * Submission Date: 2026-07-22T07:43:15.572Z
 */

# Write your MySQL query statement below
SELECT
    p.product_id,
    ROUND(
        IFNULL(SUM(p.price * u.units) / SUM(u.units), 0),
        2
    ) AS average_price
FROM Prices p
LEFT JOIN UnitsSold u
ON p.product_id = u.product_id
AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY p.product_id;