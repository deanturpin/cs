## Creating threads in C++
This is all a lot easier since `std::thread` was introduced in C++11. Now we have a platform dependent interface.

<!--
Starting in C++11, scoped static initialization is now thread-safe, but it comes with a cost: reentrancy now invokes undefined behavior.
-->

However, remember there is an overhead in creating a thread: if the operation you're repeating is quick then it will take longer overall to parallelise it. You need to profile: how long does it take to create a thread?

### Ways to create a thread
#### `std::async`
Think of it like pushing something into the background.

`std::async` executes a function asynchronously (potentially in a separate thread which might be a part of a thread pool) and returns a `std::future` that will eventually hold the result of that function call. Quite nice in the simple case, but less intuitive for multiple background operations, see [`std::async`](https://en.cppreference.com/w/cpp/thread/async).

#### `std::thread`
You will definitely forget to call `join()`.

#### `std::jthread`
Like a regular thread but you don't have to join it in the caller. It actually joins for you in the destructor; I do like this but it could also be a convenient synchronisation point.

#### Execution policies
Many of the Standard Library algorithms can take an execution policy, which is really nice way to parallelise existing code. 

### Acquiring resources
#### `std::mutex`
A standard way to protect access to something, but there are multiple ways to unlock it.

#### Acquiring multiple resources
Here be dragons! In the shape of deadlocks. There are several strategies to improve your chances of not become stuck, see the deadlock chapter for more.

You can use `std::scoped_lock` with multiple resources or single, but I think they express intention better, by virtue of having "scope" in the name.

- [Concurrency in C++: A Programmer’s Overview (part 1 of 2) - Fedor Pikus - CppNow 2022](https://www.youtube.com/watch?v=ywJ4cq67-uc)

### Standard library threading classes
- `std::mutex`
- `std::atomic`
- `std::scoped_lock`
- `std::lock_guard`
- `std::thread` and `std::join`
- `std::jthread` (auto join)

See the [Standard Library concurrency support library](https://en.cppreference.com/w/cpp/thread).

### Exercise: write a producer-consumer solution in C++
```cpp
{Write a producer-consumer solution in C++}
```

### Parallelism in the Standard Library
Many of the Standard Library algorithms can take an execution policy, which is quite an exciting way to parallelise legacy code.

- `std::execution::seq`: The execution policy type used as a unique type to disambiguate parallel algorithm overloading and require that a parallel algorithm's execution may not be parallelized
- `std::execution::par`: The execution policy type used as a unique type to disambiguate parallel algorithm overloading and indicate that a parallel algorithm's execution may be parallelized
- `std::execution::par_unseq`: The execution policy type used as a unique type to disambiguate parallel algorithm overloading and indicate that a parallel algorithm's execution may be parallelized, vectorized, or migrated across threads (such as by a parent-stealing scheduler)
- `std::execution::unseq`: The execution policy type used as a unique type to disambiguate parallel algorithm overloading and indicate that a parallel algorithm's execution may be vectorized, e.g., executed on a single thread using instructions that operate on multiple data items

#### C++ algorithms that can take an execution policy
Some of these have an `_if` version that takes a additional predicate: e.g., `std::replace` and `std::replace_if`.

1. `std::sort`
1. `std::copy`
1. `std::transform`
1. `std::accumulate`
1. `std::for_each`
1. `std::reduce`
1. `std::inclusive_scan`
1. `std::exclusive_scan`
1. `std::transform_reduce`
1. `std::remove`
1. `std::count`
1. `std::max_element`
1. `std::min_element`
1. `std::find`
1. `std::generate`

- [A Fast General Purpose Lock-Free Queue for C++](https://moodycamel.com/blog/2014/a-fast-general-purpose-lock-free-queue-for-c++.htm)
- https://stackoverflow.com/questions/26013650/threadsafe-lazy-initialization-static-vs-stdcall-once-vs-double-checked-locki/


