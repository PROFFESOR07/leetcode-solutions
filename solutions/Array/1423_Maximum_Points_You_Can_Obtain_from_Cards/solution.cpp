/*
 * Problem ID: 1423
 * Title: Maximum Points You Can Obtain from Cards
 * Difficulty: Medium
 * Topics: Array, Sliding Window, Prefix Sum
 * LeetCode URL: https://leetcode.com/problems/maximum-points-you-can-obtain-from-cards/
 * Language: C++
 * Submission Date: 2026-12-09T09:05:57.260Z
 */


class Solution {
public:
    int maxScore(vector<int>& cardPoints, int k) {
        int n = cardPoints.size();
        int windowSize = n - k;

        int totalSum = 0;
        for (int x : cardPoints) {
            totalSum += x;
        }

        if (windowSize == 0) {
            return totalSum;
        }

        int windowSum = 0;

        for (int i = 0; i < windowSize; i++) {
            windowSum += cardPoints[i];
        }

        int minWindowSum = windowSum;

        for (int i = windowSize; i < n; i++) {
            windowSum += cardPoints[i];
            windowSum -= cardPoints[i - windowSize];

            minWindowSum = min(minWindowSum, windowSum);
        }

        return totalSum - minWindowSum;
    }
};
