/*
 * Problem ID: 1075
 * Title: Project Employees I
 * Difficulty: Easy
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/project-employees-i/
 * Language: MySQL
 * Submission Date: 2026-07-23T06:01:29.457Z
 */

# Write your MySQL query statement below
SELECT
    p.project_id,
    ROUND(AVG(e.experience_years), 2) AS average_years
FROM Project p
JOIN Employee e
ON p.employee_id = e.employee_id
GROUP BY p.project_id;