## Caches

{Describe processor caches}

- __Assume any pointer indirection is a cache miss__
- Smaller working data set is better
- Use as much of a cache entry as you can: don't read a whole cache line to check one bit
- Doing more work can be faster than doing less
- Sequential memory can be very fast due to prefetching
- Fewer evicted cache lines means more data in hot cache for the rest of the program
- Mispredicted branches can evict cache entries (see [speculative execution](https://en.wikipedia.org/wiki/Speculative_execution))
- A dirty cache is not a problem for read-only data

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

### Instruction cache

- Avoid iteration over heterogeneous sequences with virtual calls (sort first)
- Make "fast paths": branch-free sequences; integrate conditionals to avoid branches: `+ (vec.size() & 1)`
- Inline cautiously
- Take advantage of PGO and WPO

### Virtual functions

The way virtual functions work may cause issues with caching.  

1. Load vtable pointer: potentially data cache miss
1. Load virtual function pointer: potentially data cache miss
1. Then code of function is called: potential instruction cache miss

But we may be able to use [CRTP](https://en.wikipedia.org/wiki/Curiously_recurring_template_pattern) to avoid the first two.

### Cache oblivious algorithm design

Typically a [cache-oblivious algorithm](https://en.wikipedia.org/wiki/Cache-oblivious_algorithm) works by a recursive divide and conquer algorithm, where the problem is divided into smaller and smaller sub-problems. Eventually, one reaches a sub-problem size that fits into cache, regardless of the cache size.

### Data-oriented design

Design to get the most value out of every single cacheline that is read. Split apart the functions and data.

### Cache locality

{Describe cache locality}

### Further reading

- [NUMA](https://en.wikipedia.org/wiki/Non-uniform_memory_access)
- [False cache line sharing](https://en.wikipedia.org/wiki/False_sharing) -- cache ping pong
- [What Every Programmer Should Know About Memory](https://akkadia.org/drepper/cpumemory.pdf).
- [What do you mean by "cache friendly"? -- Björn Fahller (code::dive 2019)](https://www.youtube.com/watch?v=Fzbotzi1gYs)
- [The Effect of Speculative Execution on Cache Performance](http://tnm.engin.umich.edu/wp-content/uploads/sites/353/2017/12/1994.04.The-Effect-Of-Speculative-Execution-On-Cache-Performance_Int_Parallel_Processing_Comp_Arch.pdf)
- [Crunching bytes](http://msinilo.pl/blog2/post/p425/)
- [Be nice to your cache](http://msinilo.pl/blog2/post/p614/)
- [MIT pipelines](https://www.youtube.com/watch?v=lZ_7FeLgkSE&list=WL&index=140)
- [Pipeline stall](https://en.wikipedia.org/wiki/Pipeline_stall)
- [Predication]( https://en.wikipedia.org/wiki/Predication_(computer\_architecture))
- [Vector processor](https://en.wikipedia.org/wiki/Vector_processor)
- [What every programmer should know about memory](https://people.freebsd.org/~lstewart/articles/cpumemory.pdf)
- [False sharing is not fun by Herb Setter](https://herbsutter.com/2009/05/15/effective-concurrency-eliminate-false-sharing/)
- [Gallery of processor cache effects by Igor Ostrovsky](http://igoro.com/archive/gallery-of-processor-cache-effects/)
- [CPU cache flushing fallacy](https://mechanical-sympathy.blogspot.com/2013/02/cpu-cache-flushing-fallacy.html)
- [Cache miss penalty on branching](https://stackoverflow.com/questions/22584961/cache-miss-penalty-on-branching)
- [Trading at the speed of light](https://www.youtube.com/watch?v=8uAW5FQtcvE)

