/*
 * Problem ID: 1141
 * Title: User Activity for the Past 30 Days I
 * Difficulty: Easy
 * Topics: Database
 * LeetCode URL: https://leetcode.com/problems/user-activity-for-the-past-30-days-i/
 * Language: MySQL
 * Submission Date: 2026-08-04T17:16:03.802Z
 */

# Write your MySQL query statement below
SELECT
    activity_date AS day,
    COUNT(DISTINCT user_id) AS active_users
FROM Activity
WHERE activity_date BETWEEN '2019-06-28' AND '2019-07-27'
GROUP BY activity_date;