/*
 * Problem ID: 2356
 * Title: Number of Unique Subjects Taught by Each Teacher
 * Difficulty: Easy
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/
 * Language: MySQL
 * Submission Date: 2026-08-01T11:45:10.608Z
 */

# Write your MySQL query statement below
SELECT
    teacher_id,
    COUNT(DISTINCT subject_id) AS cnt
FROM Teacher
GROUP BY teacher_id;