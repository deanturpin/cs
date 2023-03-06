## Creating threads in C++
This is all a lot easier since `std::thread` was introduced in C++11. No we have a platform dependent interface.

### Ways to create a thread
#### `std::async`
Think of it like pushing something into the background.

#### `std::thread`
You will definitely forget to call `join()`.

#### `std::jthread`
Like a regular thread but you don't have to join it in the caller. It actually joins for you in the destructor; I do like this but it could also be a convenient synchronisation point.

#### Execution policies
Many of the Standard Library algorithms can take an execution policy, which is really nice way to parallelise existing code. However, remember there is an overhead in creating a thread: if the operation you're repeating is quick then it will take longer overall to parallelise it.

### Acquiring resources
#### `std::mutex`
A standard way to protect access to something, but there are multiple ways to unlock it.

#### Acquiring multiple resources
Here be dragons! In the shape of deadlocks. There are several strategies to improve your chances of not become stuck, see the deadlock chapter for more.

You can use `std::scoped_lock` with multiple resources or single, but I think they express intention better, by virtue of having "scope" in the name.

- [Concurrency in C++: A Programmer’s Overview (part 1 of 2) - Fedor Pikus - CppNow 2022](https://www.youtube.com/watch?v=ywJ4cq67-uc)

