/*
 * Problem ID: 66
 * Title: Plus One
 * Difficulty: Easy
 * Topics: Array, Math
 * LeetCode URL: https://leetcode.com/problems/plus-one/
 * Language: C++
 * Submission Date: 2026-12-07T20:28:59.722Z
 */


class Solution {
public:
    vector<int> plusOne(vector<int>& digits) {
        int n = digits.size();

        for (int i = n - 1; i >= 0; i--) {
            if (digits[i] < 9) {
                digits[i]++;
                return digits;
            }

            digits[i] = 0;
        }

        digits.insert(digits.begin(), 1);

        return digits;
    }
};
