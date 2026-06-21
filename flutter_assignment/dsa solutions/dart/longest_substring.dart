// ignore_for_file: avoid_print
//
// Part 2 - Q2: Longest Substring Without Repeating Characters.
//
// Input:  "abcabcbb"  ->  Output: 3  ("abc")
//
// Approach: sliding window with a hash map of the last index each character was
// seen. We expand the window's right edge one character at a time; when we hit a
// repeat that lies inside the current window, we jump the left edge to just past
// the previous occurrence. The answer is the largest window width seen.
//
// Time:  O(n) - each character is visited once.
// Space: O(min(n, charset)) - the map of last-seen indices.
//
// Run: dart solutions/dart/longest_substring.dart

int lengthOfLongestSubstring(String s) {
  final lastIndex = <String, int>{};
  var longest = 0;
  var start = 0; // Left edge of the current window.

  for (var end = 0; end < s.length; end++) {
    final ch = s[end];
    // If we've seen `ch` inside the current window, shrink from the left.
    if (lastIndex.containsKey(ch) && lastIndex[ch]! >= start) {
      start = lastIndex[ch]! + 1;
    }
    lastIndex[ch] = end;
    final windowLength = end - start + 1;
    if (windowLength > longest) longest = windowLength;
  }
  return longest;
}

void main() {
  print(lengthOfLongestSubstring('abcabcbb')); // 3
  print(lengthOfLongestSubstring('bbbbb')); // 1
  print(lengthOfLongestSubstring('pwwkew')); // 3
  print(lengthOfLongestSubstring('')); // 0
  print(lengthOfLongestSubstring('dvdf')); // 3
}
