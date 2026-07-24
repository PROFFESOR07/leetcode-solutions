/*
 * Problem ID: 242
 * Title: Valid Anagram
 * Difficulty: Easy
 * Topics: Hash Table, String, Sorting
 * LeetCode URL: https://leetcode.com/problems/valid-anagram/
 * Language: C++
 * Submission Date: 2026-07-24T06:31:56.494Z
 */

class Solution {
public:
    bool isAnagram(string s, string t) {
        if(s.length() != t.length()){
            return false;
        }

        vector<int> freq(26, 0);

        for(int i = 0; i < s.length(); i++){
            freq[s[i] - 'a']++;
        }

        for(int i = 0; i < t.length(); i++){
            freq[t[i] - 'a']--;
        }

        for(int count : freq){
            if(count != 0){
                return false;
            }
        }

        return true;
    }
};