// Part 3 - Q4: Reverse a string WITHOUT using built-in methods.
//
// No StringBuilder.reverse(), no Collections.reverse(), no helper utilities.
// We convert the string to a char array and swap characters from both ends
// moving inward (the classic two-pointer technique).
//
// Time:  O(n)   - each character is touched once.
// Space: O(n)   - the char array (strings are immutable in Java).
//
// Compile & run:
//   javac solutions/java/ReverseString.java
//   java -cp solutions/java ReverseString

public class ReverseString {

    public static String reverse(String input) {
        if (input == null) {
            return null;
        }
        char[] chars = input.toCharArray();
        int left = 0;
        int right = chars.length - 1;

        while (left < right) {
            char temp = chars[left];
            chars[left] = chars[right];
            chars[right] = temp;
            left++;
            right--;
        }
        return new String(chars);
    }

    public static void main(String[] args) {
        System.out.println(reverse("hello"));     // olleh
        System.out.println(reverse("Flutter"));   // rettulF
        System.out.println(reverse("a"));         // a
        System.out.println(reverse(""));          // (empty)
        System.out.println(reverse("racecar"));   // racecar
    }
}
