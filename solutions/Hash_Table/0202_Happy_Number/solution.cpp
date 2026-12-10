/*
 * Problem ID: 202
 * Title: Happy Number
 * Difficulty: Easy
 * Topics: Hash Table, Math, Two Pointers, Floyd's Cycle Finding Algorithm
 * LeetCode URL: https://leetcode.com/problems/happy-number/
 * Language: C++
 * Submission Date: 2026-12-10T09:08:55.287Z
 */

class Solution {
public:
    int getnext(int n){
        
        int sum = 0;

        while(n > 0){
            int digit = n % 10;
            sum += digit * digit;
            n = n/10;
        }
        return sum;
    }

    bool isHappy(int n) {
        int slow = n;
        int fast = n;

        do{
            slow = getnext(slow);
            fast = getnext(getnext(fast));
        }
        while(slow!=fast);

        return slow == 1;
    }
};