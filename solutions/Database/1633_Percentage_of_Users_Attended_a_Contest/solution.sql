/*
 * Problem ID: 1633
 * Title: Percentage of Users Attended a Contest
 * Difficulty: Easy
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/percentage-of-users-attended-a-contest/
 * Language: MySQL
 * Submission Date: 2026-07-25T05:27:26.458Z
 */

# Write your MySQL query statement below
SELECT
    contest_id,
    ROUND(COUNT(user_id) * 100.0 / (SELECT COUNT(*) FROM Users), 2) AS percentage
FROM Register
GROUP BY contest_id
ORDER BY percentage DESC, contest_id ASC;