/*
 * Problem ID: 1211
 * Title: Queries Quality and Percentage
 * Difficulty: Easy
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/queries-quality-and-percentage/
 * Language: MySQL
 * Submission Date: 2026-07-28T05:47:23.370Z
 */

# Write your MySQL query statement below
SELECT
    query_name,
    ROUND(AVG(rating * 1.0 / position), 2) AS quality,
    ROUND(
        AVG(CASE WHEN rating < 3 THEN 1 ELSE 0 END) * 100,
        2
    ) AS poor_query_percentage
FROM Queries
GROUP BY query_name;