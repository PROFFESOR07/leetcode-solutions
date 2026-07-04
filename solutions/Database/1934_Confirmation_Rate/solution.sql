/*
 * Problem ID: 1934
 * Title: Confirmation Rate
 * Difficulty: Medium
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/confirmation-rate/
 * Language: MySQL
 * Submission Date: 2026-07-04T14:41:42.504Z
 */

# Write your MySQL query statement below
SELECT
    s.user_id,
    ROUND(
        IFNULL(
            AVG(
                CASE
                    WHEN c.action = 'confirmed'
                    THEN 1
                    ELSE 0
                END
            ),
            0
        ),
        2
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
ON s.user_id = c.user_id
GROUP BY s.user_id;