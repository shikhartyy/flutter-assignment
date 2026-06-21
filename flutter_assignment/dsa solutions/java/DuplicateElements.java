// Part 3 - Q5: Find duplicate elements in an array.
//
// We use a HashSet: while iterating, the first time a value fails to be added
// to `seen` it means we've encountered it before, so it's a duplicate. A second
// set (`duplicates`) keeps each duplicate reported only once.
//
// Time:  O(n)   - single pass.
// Space: O(n)   - the two sets.
//
// Compile & run:
//   javac solutions/java/DuplicateElements.java
//   java -cp solutions/java DuplicateElements

import java.util.HashSet;
import java.util.Set;

public class DuplicateElements {

    public static Set<Integer> findDuplicates(int[] numbers) {
        Set<Integer> seen = new HashSet<>();
        Set<Integer> duplicates = new HashSet<>();

        for (int number : numbers) {
            // add() returns false if the value was already present.
            if (!seen.add(number)) {
                duplicates.add(number);
            }
        }
        return duplicates;
    }

    public static void main(String[] args) {
        int[] input = {1, 2, 3, 2, 5, 1, 8, 8, 8};
        System.out.println(findDuplicates(input)); // [1, 2, 8]

        int[] noDupes = {1, 2, 3, 4};
        System.out.println(findDuplicates(noDupes)); // []
    }
}
