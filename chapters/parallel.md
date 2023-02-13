## Parallelism

### Kinds of parallelism
- Bit level
- Instruction level (ILP)
- Data (DLP/SIMD)
- Task parallelism (TLP/MIMD)

### The iron law of performance!
See [wikipedia](https://en.wikipedia.org/wiki/Iron_law_of_processor_performance).

```
time/program = instructions/program * clockCycles/instruction * time/clockCycles
```

### Amdahl's law
{Describe Amdahl's law}

<!--
Amdahl's law shows the maximum speed up that can be achieved by parallelising a pipeline is related to the proportion that can be done in parallel. If you can only do 10% in parallel, the best that can be achieved if that now takes zero time is 90% for the overall process.
-->

Extra cores are great but making use of them is difficult.

- [YouTube/MIT - parallel processing](https://www.youtube.com/watch?v=aZqPLM0wrlY).
- [Out-of-order execution - OoO](https://en.wikipedia.org/wiki/Out-of-order_execution) of multiple instructions simultaneously
- Branch prediction versus branch target prediction
- [SSE and AVX](https://www.codingame.com/playgrounds/283/sse-avx-vectorization/what-is-sse-and-avx)
- [Moore's law hits the roof](https://www.agner.org/optimize/blog/read.php?i=417)
- [Accelerated Massive Parallelism](https://en.wikipedia.org/wiki/C%2B%2B_AMP)
- [Pluralsight - High-performance Computing in C++](https://app.pluralsight.com/library/courses/cpp-high-performance-computing/table-of-contents)

