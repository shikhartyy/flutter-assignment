// ignore_for_file: avoid_print
//
// Part 2 - Q1: Two Sum (optimized from O(n^2) to O(n)).
//
// Given an array of integers `nums` and an integer `target`, return the indices
// of the two numbers that add up to `target`.
//
// Approach: a single pass with a hash map. For each number we check whether its
// complement (target - num) was already seen; if so we have the answer. Storing
// each number's index as we go means each lookup is O(1).
//
// Time:  O(n) - one pass over the array.
// Space: O(n) - the hash map of seen values.
//
// Run: dart solutions/dart/two_sum.dart

List<int>? twoSum(List<int> nums, int target) {
  final seen = <int, int>{}; // value -> index
  for (var i = 0; i < nums.length; i++) {
    final complement = target - nums[i];
    if (seen.containsKey(complement)) {
      return [seen[complement]!, i];
    }
    seen[nums[i]] = i;
  }
  return null; // No valid pair found.
}

void main() {
  print(twoSum([2, 7, 11, 15], 9)); // [0, 1]
  print(twoSum([3, 2, 4], 6)); // [1, 2]
  print(twoSum([3, 3], 6)); // [0, 1]
  print(twoSum([1, 2, 3], 100)); // null
}
