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

### Binary search trees
`std::set/map` are implemented using a red-black tree, a type of balanced binary search tree.

#### Self-balancing binary search trees
A balanced tree is one of height O(log n), where n is the number of nodes in
the tree.

- [Red Black tree](https://en.wikipedia.org/wiki/Red%E2%80%93black_tree)
- [B-Tree](https://en.wikipedia.org/wiki/B-tree)
- AVL tree
- [k-d tree](https://en.wikipedia.org/wiki/K-d_tree)

### Features
- Sorted hierarchy of data
- Left most node is the smallest, right most node is the largest

### Hash tables
`std::unordered_set/map` are implemented using hash tables.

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

- [Time complexities for different data structures](https://www.geeksforgeeks.org/time-complexities-of-different-data-structures/).
- [Choosing the right container](https://medium.com/@rodrigues.b.nelson/choosing-wisely-c-containers-and-big-oh-complexity-64f9bd1e7e4c).
- Where does O(nlogn) comes from? [Stirling's approximation](https://en.wikipedia.org/wiki/Stirling%27s_approximation) is where.

---

