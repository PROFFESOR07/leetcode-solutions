/*
 * Problem ID: 620
 * Title: Not Boring Movies
 * Difficulty: Easy
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/not-boring-movies/
 * Language: MySQL
 * Submission Date: 2026-07-05T11:10:20.545Z
 */

# Write your MySQL query statement below
SELECT *
FROM Cinema
WHERE id % 2 = 1
AND description != 'boring'
ORDER BY rating DESC;