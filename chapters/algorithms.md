## Algorithms
The Jonathan Boccara CppCon [105 STL Algorithms in Less Than an Hour](https://www.youtube.com/watch?v=2olsGf6JIkU) is well worth a watch for a quick overview.

### Sorting
Quicksort is the posterboy of sorting algorithms.

{Complexity of Quicksort}

Below is a Python implementation just for fun. But how is it implemented in C++?

```python
{Implementation of Quicksort in Python}
```

### std::sort uses Introsort
{Describe Introsort}

Introsort is in place but not stable. The Standard Library has `stable_` versions of various sorting algorithms.

> If additional memory is available, `stable_sort` remains O(n ∗ logn). However, if it fails to allocate, it will degrade to an O(n ∗ logn ∗ logn) algorithm.
-- https://leanpub.com/cpp-algorithms-guide

#### Small array threshold
The threshold for switching to insertion sort varies for each compiler.

- Visual Studio 32
- GNU 16
- Clang is 30 for trivially constructible objects, otherwise 6

### `std::list`
`std::sort` requires random access to the elements, so `std::list` has its own
sort method, but it still (approximately) conforms to O(n log n). It can be
implemented with merge sort as moving elements is cheap with a linked list.

### Other sorting algorithms
All of these are Θ(n log n) in all cases apart from Timsort has a Ω(n) and
Quicksort has a terrible O(n^2) (if we happen to always pick the worst pivot).
Quicksort is a good all rounder with O(n log n) average case. But it does have
a O(n^2) worst case. It is said that this can be avoided by picking the pivot
carefully but an example could be constructed where the chosen pivot is always
the worst case.

- Mergesort breaks the problem into smallest units then combine adjacent
- Timsort finds runs of already sorted elements and then use mergesort, O(n) if already sorted
- Heapsort can be thought of as an improved selection sort
- Radix sort is a completely different solution to the problem
- A sorted array is already a heap

### Considerations
- Size of input
- Type of input: e.g., partially sorted, random

### Complexities of common sorting algorithms
{Compare the complexities of various sorting algorithms}

### Parallelism in the Standard Library
Many of the Standard Library algorithms can take an execution policy, which is quite an exciting way to parallelise legacy code.

- `std::execution::seq`
- `std::execution::par`
- `std::execution::par_unseq`
- `std::execution::unseq`

- [Hacking Cpp -- a nice breakdown of Standard Library algorithms](https://hackingcpp.com/cpp/std/algorithms/finding.html)
- [Sorting Algorithms on Wikipedia](https://en.wikipedia.org/wiki/Sorting_algorithm)
- [Sorting Algorithms: Speed Is Found In The Minds of People - Andrei Alexandrescu - CppCon 2019](https://www.youtube.com/watch?v=FJJTYQYB1JQ).
- [Sorting animation](https://www.cs.usfca.edu/~galles/visualization/ComparisonSort.html)
- [Selection and insertion sort are actually the same thing](https://www.youtube.com/watch?v=pcJHkWwjNl4)
- [Analysis of algorithms set 3 asymptotic notations](https://www.geeksforgeeks.org/analysis-of-algorithms-set-3asymptotic-notations/)
- [The Intuitive Guide to Data Structures And Algorithms](https://www.interviewcake.com/data-structures-and-algorithms-guide)
- [Stony Brook Algorithm Repository](http://algorist.com/sections/Numerical_Problems.html)

