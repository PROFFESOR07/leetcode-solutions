/*
 * Problem ID: 570
 * Title: Managers with at Least 5 Direct Reports
 * Difficulty: Medium
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/managers-with-at-least-5-direct-reports/
 * Language: MySQL
 * Submission Date: 2026-07-03T15:58:03.841Z
 */

# Write your MySQL query statement below
SELECT name
FROM Employee
WHERE id IN (
    SELECT managerId
    FROM Employee
    GROUP BY managerId
    HAVING COUNT(*) >= 5
);