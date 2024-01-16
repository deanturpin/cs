## Branch prediction

> In summary, branch prediction focuses on predicting the outcome of a specific branch instruction to enable speculative execution, while branch target prediction aims to predict the target address of a branch to reduce the delay in fetching and decoding subsequent instructions. Both techniques are utilized in modern processors to optimize instruction execution and improve overall performance.

OpenAI:
_
{Describe branch prediction}
_

- [Out-of-order execution - OoO](https://en.wikipedia.org/wiki/Out-of-order_execution) of multiple instructions simultaneously
- Branch prediction versus branch target prediction

### C++ attributes

> When the `[[likely]]` attribute is applied, it suggests to the compiler that the branch following the attribute is frequently executed. This allows the compiler to prioritize the optimization of code paths that are more likely to be taken, potentially resulting in better performance.

> However, it's important to note that the `[[likely]]` attribute is just a hint, and it does not guarantee any specific behavior or optimization. The behavior of `[[likely]]` can vary depending on the compiler and its version. Some compilers may ignore the attribute altogether, while others may consider it as a hint for optimization.

