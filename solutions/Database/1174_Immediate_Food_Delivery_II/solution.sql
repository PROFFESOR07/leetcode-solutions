/*
 * Problem ID: 1174
 * Title: Immediate Food Delivery II
 * Difficulty: Medium
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/immediate-food-delivery-ii/
 * Language: MySQL
 * Submission Date: 2026-07-30T18:19:34.798Z
 */

# Write your MySQL query statement below
SELECT
    ROUND(
        AVG(
            CASE
                WHEN d.order_date = d.customer_pref_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100,
        2
    ) AS immediate_percentage
FROM Delivery d
JOIN (
    SELECT
        customer_id,
        MIN(order_date) AS first_order
    FROM Delivery
    GROUP BY customer_id
) first_orders
ON d.customer_id = first_orders.customer_id
AND d.order_date = first_orders.first_order;