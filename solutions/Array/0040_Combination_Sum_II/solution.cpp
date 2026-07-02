/*
 * Problem ID: 40
 * Title: Combination Sum II
 * Difficulty: Medium
 * Topics: Array, Backtracking
 * LeetCode URL: https://leetcode.com/problems/combination-sum-ii/
 * Language: C++
 * Submission Date: 2026-07-02T17:18:54.046Z
 */

class Solution {
public:
    void solve(int index, int target, vector<int>& candidates,
        vector<int>& curr, vector<vector<int>>& ans) {

        if (target == 0) {
            ans.push_back(curr);
            return;
        }

        for (int i = index; i < candidates.size(); i++) {

            // Skip duplicates at the same recursion level
            if (i > index && candidates[i] == candidates[i - 1])
                continue;

            // Since array is sorted, no need to continue
            if (candidates[i] > target)
                break;

            curr.push_back(candidates[i]);

            // Move to next index because each element can be used only once
            solve(i + 1, target - candidates[i], candidates, curr, ans);

            curr.pop_back();
        }
    }

    vector<vector<int>> combinationSum2(vector<int>& candidates, int target) {

        sort(candidates.begin(), candidates.end());

        vector<vector<int>> ans;
        vector<int> curr;

        solve(0, target, candidates, curr, ans);

        return ans;
    }
};