## Caches
{Describe processor caches}

- __Assume any pointer indirection is a cache miss__ -- what does this mean for virtual methods?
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
- [The Effect of Speculative Execution on Cache Performance](http://tnm.engin.umich.edu/wp-content/uploads/sites/353/2017/12/1994.04.The-Effect-Of-Speculative-Execution-On-Cache-Performance_Int_Parallel_Processing_Comp_Arch.pdf)

