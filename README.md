<!--
There's the usual concerns about computers taking our jobs, but the computers don't know how to tailor the response for your target audience. I see it as a complementary technology: spend your time writing the things that only you know how to write and let the AI fill in the established/easy bits. 

As an aside, I see it as beneficial for anybody who has difficulty writing -- for whatever reason, be it physical or mental. 

- Create OpenAI account
- Create API key in preferences
- Fork this repo
- Add your API key as a secret variable: OPENAI_API_KEY
- Update README.md with your questions: anything you want OpenAI to resolve you put in curly braces; note each query does take a few seconds
- Commit to run the pipe
- Check Pages to see your generated web page
-->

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

{Enumerate the fundamental computer science data structures}

std::set/map are implemented using a red-black tree, a type of balanced binary search tree.

std::unordered_set/map are implemented using hash tables.

### Heaps and Red-Black trees
{What is the difference between a heap and a binary search tree?}

### C++ Standard Library container complexities
{Markdown table of the C++ Standard Library containers and their complexities}

---

## Algorithms
The Jonathan Boccara CppCon [105 STL Algorithms in Less Than an Hour](https://www.youtube.com/watch?v=2olsGf6JIkU) is well worth a watch for a quick overview.

### Quicksort
The posterboy of sorting algorithms.

{Complexity of Quicksort}

Here's a Haskell implementation just for fun.
```python
{Implementation of Quicksort in Haskell}
```

But how is it implemented in C++?

### std::sort uses Introsort
{Describe Introsort}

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

## Object-oriented programming
{Describe object-oriented programming}

### Polymorphism
{Describe the types of polymorphism}

### Virtual destructors
A standard question at interviews! A very nuanced feature of OOP in C++ and you can now test this with type traits.

{In C++, when should destructors be declared virtual?}

## Design patterns
{Describe the objective of design patterns}

### Common patterns
{Enumerate the common design patterns}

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

## Cache misses
There are three kinds of cache misses:
1. Instruction read miss
1. Data read miss
1. Data write miss

{Describe cache misses}

- [What Every Programmer Should Know About Memory](https://akkadia.org/drepper/cpumemory.pdf).
- [What do you mean by "cache friendly"? -- Björn Fahller (code::dive 2019)](https://www.youtube.com/watch?v=Fzbotzi1gYs&feature=youtu.be)

## Important speeds you should be aware of
```
           0.5 ns - CPU L1 dCACHE reference
           1   ns - speed-of-light (a photon) travel a 1 ft (30.5cm) distance
           5   ns - CPU L1 iCACHE Branch mispredict
           7   ns - CPU L2  CACHE reference
          71   ns - CPU cross-QPI/NUMA best  case on XEON E5-46*
         100   ns - MUTEX lock/unlock
         100   ns - own DDR MEMORY reference
         135   ns - CPU cross-QPI/NUMA best  case on XEON E7-*
         202   ns - CPU cross-QPI/NUMA worst case on XEON E7-*
         325   ns - CPU cross-QPI/NUMA worst case on XEON E5-46*
      10,000   ns - Compress 1K bytes with Zippy PROCESS
      20,000   ns - Send 2K bytes over 1 Gbps NETWORK
     250,000   ns - Read 1 MB sequentially from MEMORY
     500,000   ns - Round trip within a same DataCenter
  10,000,000   ns - DISK seek
  10,000,000   ns - Read 1 MB sequentially from NETWORK
  30,000,000   ns - Read 1 MB sequentially from DISK
 150,000,000   ns - Send a NETWORK packet CA -> Netherlands
|   |   |   |
|   |   | ns|
|   | us|
| ms|
```

## SOLID
{Enumerate the SOLID design principles}

## GRASP
{List the GRASP design principles}

## Books
- [A Complete Guide to Standard C++ Algorithms](https://leanpub.com/cpp-algorithms-guide)
- [C++ Best Practices](https://leanpub.com/cppbestpractices)

## To round things off, let's have some interview questions
{Enumerate ten C++ interview questions}

