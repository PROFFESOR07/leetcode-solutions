/*
 * Problem ID: 1193
 * Title: Monthly Transactions I
 * Difficulty: Medium
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/monthly-transactions-i/
 * Language: MySQL
 * Submission Date: 2026-07-29T14:21:36.520Z
 */

# Write your MySQL query statement below
SELECT
    DATE_FORMAT(trans_date, '%Y-%m') AS month,
    country,
    COUNT(*) AS trans_count,
    SUM(CASE WHEN state = 'approved' THEN 1 ELSE 0 END) AS approved_count,
    SUM(amount) AS trans_total_amount,
    SUM(CASE WHEN state = 'approved' THEN amount ELSE 0 END) AS approved_total_amount
FROM Transactions
GROUP BY month, country;