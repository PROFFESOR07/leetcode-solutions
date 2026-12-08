/*
 * Problem ID: 11
 * Title: Container With Most Water
 * Difficulty: Medium
 * Topics: Array, Two Pointers, Greedy
 * LeetCode URL: https://leetcode.com/problems/container-with-most-water/
 * Language: C++
 * Submission Date: 2026-12-08T11:22:56.464Z
 */


class Solution {
public:
    int maxArea(vector<int>& height) {
        int left = 0;
        int right = height.size() - 1;

        int maxArea = 0;

        while(left < right) {

            int area = min(height[left], height[right]) * (right - left);

            maxArea = max(maxArea, area);

            if(height[left] < height[right]) {
                left++;
            }
            else {
                right--;
            }
        }

        return maxArea;
    }
};
