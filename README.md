# Computer Science Essentials for C++ developers (augmented by OpenAI)

This documentation has been augmented by OpenAI; so let's start with a haiku written by a computer.

## An ode to C++
```
{Write a haiku about C++}
```

## Complexity
You should be comfortable explaining the complexity of your code. See the [Big O Cheatsheet](https://www.bigocheatsheet.com/)

{Markdown table of common complexities}

### Comparing two fundamental data structures
{Compare the complexity of linked lists and arrays}

---

## The C++ Standard Library containers
{Why use the C++ Standard Library containers?}

{Enumerate the C++ Standard Library containers}

### Categories of containers
{Describe sequence versus associative containers.}

---

## Qt
Qt is a common library used in many industries.
{What is the latest Qt version?}

{What are the benefits of using Qt containers?}

### Qt containers
Qt offers similar but not drop-in replacements for the Standard Library. Qt also redefines a lot of the core types and they can easily creep into nearby code.

{Enumerate the Qt containers}

---

## Data structures
It's essential to know the common data structures and their properties.

The conventional wisdom for when to use a linked list over contiguous storage
hasn't applied for years: you have to test. If everything is in a cache, a
vector might outperform a linked list for insertion.

```
time/program = instructions/program * clockCycles/instruction * time/clockCycles
```

Also see [Iron Law of processor performance](https://en.wikipedia.org/wiki/Iron_law_of_processor_performance).


{Enumerate the fundamental computer science data structures}

### Red-black trees
`std::set/map` are implemented using a red-black tree, a type of balanced binary search tree.

### Hash tables
`std::unordered_set/map` are implemented using hash tables.

### Self-balancing binary search trees
A balanced tree is one of height O(log n), where n is the number of nodes in
the tree.

- [Red Black tree](https://en.wikipedia.org/wiki/Red%E2%80%93black_tree)
- [B-Tree](https://en.wikipedia.org/wiki/B-tree)
- [k-d tree](https://en.wikipedia.org/wiki/K-d_tree)

- Sorted hierarchy of data
- A root node
- Left most node is the smallest, right most node is the largest
- Adding nodes that already exist: add to the right (larger)

### Heaps
> A heap is a useful data structure when it is necessary to repeatedly remove
> the object with the highest (or lowest) priority.

{What is the difference between a heap and a binary search tree?}

Support of random access iterators is required to keep a heap structure internally at all times

A [B-heap](https://en.wikipedia.org/wiki/B-heap) is a binary heap implemented to keep subtrees in a single page.

Hash tables have an amortized complexity of O(1) unless there are collisions. Worst case, if everything is in the same bin, then it is O(n).

Unordered maps and set are implemented using hash tables.

### Singly linked lists
Adding/removing at the beginning is O(1), but adding at the end means search the whole list, therefore O(n). Searching is also O(n).

### Doubly Linked Lists
Store a pointer to the beginning and end. Therefore operations on the end are also O(1).

### C++ Standard Library container complexities
{Markdown table of the C++ Standard Library containers and their complexities}

See [time complexities for different data structures](https://www.geeksforgeeks.org/time-complexities-of-different-data-structures/).

See [choosing the right container](https://medium.com/@rodrigues.b.nelson/choosing-wisely-c-containers-and-big-oh-complexity-64f9bd1e7e4c).

Where does O(nlogn) comes from? [Stirling's approximation](https://en.wikipedia.org/wiki/Stirling%27s_approximation) is where.

---

## Algorithms
The Jonathan Boccara CppCon [105 STL Algorithms in Less Than an Hour](https://www.youtube.com/watch?v=2olsGf6JIkU) is well worth a watch for a quick overview.

### Sorting
Quicksort is the posterboy of sorting algorithms.

{Complexity of Quicksort}

Below is a Haskell implementation just for fun. But how is it implemented in C++?

```python
{Implementation of Quicksort in Haskell}
```

### std::sort uses Introsort
{Describe Introsort}

Introsort is in place but not stable. The Standard Library has `stable_` versions of various sorting algorithms.

> If additional memory is available, stable_sort remains O(n ∗ logn). However, if it fails to allocate, it will degrade to an O(n ∗ logn ∗ logn) algorithm.
https://leanpub.com/cpp-algorithms-guide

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

- Mergesort breaks the problem into smallest units then combine adjacent.
- Timsort finds runs of already sorted elements and then use mergesort. O(n) if already sorted.
- Heapsort can be thought of as an improved selection sort.
- Radix sort is a completely different solution to the problem.
- A sorted array is already a heap.

### Considerations
- Size of input
- Type of input (partially sorted, random)

### Quicksort small array threshold
- VS 32
- GNU 16
- clang is 30 for trivially constructible objects, otherwise 6

{Compare the complexities of various sorting algorithms}

- [Sorting Algorithms on Wikipedia](https://en.wikipedia.org/wiki/Sorting_algorithm)
- [Sorting Algorithms: Speed Is Found In The Minds of People - Andrei Alexandrescu - CppCon 2019](https://www.youtube.com/watch?v=FJJTYQYB1JQ).
- [Sorting animation](https://www.cs.usfca.edu/~galles/visualization/ComparisonSort.html)
- [Selection and insertion sort are actually the same thing](https://www.youtube.com/watch?v=pcJHkWwjNl4)
- [Analysis of algorithms set 3 asymptotic notations](https://www.geeksforgeeks.org/analysis-of-algorithms-set-3asymptotic-notations/)
- [The Intuitive Guide to Data Structures And Algorithms](https://www.interviewcake.com/data-structures-and-algorithms-guide)
- [Stony Brook Algorithm Repository](http://algorist.com/sections/Numerical_Problems.html)

---

## Networking
### "Please Do Not Take Salami Pizza Away"
See [OSI on Wikipedia](https://en.wikipedia.org/wiki/OSI_model).

{Markdown table of the 7 OSI layers}

### Three way handshake
SYN stands for "synchronise". See [three-way handshake](https://en.wikipedia.org/wiki/Handshaking#TCP_three-way_handshake).

{Describe the TCP three way handshake}

```
=> SYN
<= SYN-ACK
=> ACK
=> HTTP (request)
<= ACK
<= HTTP (response)
=> ACK
=> FIN
<= FIN-ACK
=> ACK
```

---

## Object-oriented programming
{Describe object-oriented programming}

### Polymorphism
{Describe the types of polymorphism}

### Virtual destructors
A standard question at interviews! A very nuanced feature of OOP in C++ and you can now test this with type traits.

{In C++, when should destructors be declared virtual?}

### RAII
{Describe RAII}

---

## Design patterns
{Describe the objective of design patterns}

### Common patterns
{Enumerate the common design patterns}

---

## Template metaprogramming
"Generic programming is why we can't have nice things"
-- [Andrei Alexandrescu](https://en.wikipedia.org/wiki/Andrei_Alexandrescu)

- Move computations from run-time to compile-time, with run-time performance benefits
- `constexpr` -- find undefined behaviour at compile time
- The template rabbit hole goes deep!

{Describe template metaprogramming}

{Describe the use of templates in the C++ Standard Library}

### SFINAE
{Describe SFINAE}

---

## Caches
{Describe processor caches}

- Assume any pointer indirection is a cache miss -- what does this mean for virtual methods?
- Smaller working data set is better
- Use as much of a cache entry as you can: don't read a whole cache line to check one bit
- Doing more work can be faster than doing less
- Sequential memory can be very fast due to prefetching
- Fewer evicted cache lines means more data in hot cache for the rest of the program
- Mispredicted branches can evict cache entries (see [speculative execution](https://en.wikipedia.org/wiki/Speculative_execution))

### Cache coherence
{Describe cache coherence}


### Cache misses
There are three kinds of cache misses:

1. Instruction read miss
1. Data read miss
1. Data write miss

{Describe cache misses}

### Data cache
- Straight line code (no branches)
- Linear array traversal
- Integrate conditionals to avoid branches: `+ (vec.size() & 1)`

### Instruction cache
- Avoid iteration over heterogeneous sequences with virtual calls (sort first)
- Make "fast paths" - branch-free sequences
- Inline cautiously
- Take advantage of PGO and WPO

### Virtual functions
1. Load vtable pointer -- potential data cache miss
1. Load virtual function pointer -- potential data cache miss
1. Then code of function is called -- potential instruction cache miss

Can use CRTP to avoid first two.

- [What Every Programmer Should Know About Memory](https://akkadia.org/drepper/cpumemory.pdf).
- [What do you mean by "cache friendly"? -- Björn Fahller (code::dive 2019)](https://www.youtube.com/watch?v=Fzbotzi1gYs&feature=youtu.be)

---

## Important speeds you should be aware of

| Speed | Description |
|---|---|
|            0.5 ns | CPU L1 dCACHE reference |
|            1   ns | speed-of-light (a photon) travel a 1 ft (30.5cm) distance |
|            5   ns | CPU L1 iCACHE Branch mispredict |
|            7   ns | CPU L2  CACHE reference |
|          100   ns | MUTEX lock/unlock |
|          100   ns | own DDR MEMORY reference |
|       20,000   ns | Send 2K bytes over 1 Gbps NETWORK |
|      250,000   ns | Read 1 MB sequentially from MEMORY |
|   10,000,000   ns | Read 1 MB sequentially from NETWORK |
|  150,000,000   ns | Send a NETWORK packet CA -> Netherlands |

---

## SOLID
{Enumerate the SOLID design principles}

### GRASP
Less common but another set of principles to consider.

{List the GRASP design principles}

---

## Let's have some interview questions
{Enumerate ten C++ interview questions}

---
## Books
- [A Complete Guide to Standard C++ Algorithms](https://leanpub.com/cpp-algorithms-guide)
- [C++ Best Practices](https://leanpub.com/cppbestpractices)

