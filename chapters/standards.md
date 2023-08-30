## C++ standards

Features of note since C++11.

### C++23

From the [presentation](https://www.youtube.com/watch?v=b0NkuoUkv0M) by Marc Gregoire (CppCon 2022).

- Multidimensional array operator: `data[x, y, z]` and `std::mdspan`
- Deducing this -- simplify a lot of const ref overloads
- `consteval` -- immediate functions: only execute at compile time
- `uz` literals
- Unicode assigned name
- A standard coroutine generator defined in `<generator>`
- `.contains` for strings and containers
- `<stack_trace>`
- `std::expected`
- `std::byteswap`
- Extended `constexpr` for `std::optional` and `std::variant`
- `std::ranges::fold_left` (gcc 13.1)
- `std::views::slide`
- `std::views::enumerate` (gcc 13.2) -- easily enumerate your range-based for loops, you get a pair of index and the element

#### Not implemented yet

Not supported in gcc 13.2.

- `std::print`
- `flat_map` -- map implemented with contiguous storage (vector)
- New container adapters: `std::flat_map` `std::flat_set`
- `import <iostream>;` -- modules
- `ranges_to<>` -- convert a range to a vector (for instance)
- `join/join_with` -- I've had no luck with these outside of a trivial example

### Ranges and views (part two)

A lot of effort has gone into ranges and views C++23.

#### std::ranges

- `starts_with`
- `shift_left`
- `ranges::to` -- not supported in gcc 13.2
- `find_if`
- `contains`
- `contains_subrange`

#### std::views

- `zip`
- `adjacent`
- `pairwise`
- `chunk`
- `slide`
- `chunk_by`
- `stride` -- take every nth element
- `repeat`
- `iota` -- infinite views may be more performant as no boundary check

### C++20

- Ranges and views -- part one
- `.contains` for maps
- `.starts_with` for strings
- `std::jthread` -- thread you don't have to explicitly join (it's the same as `std::thread` but joins in the destructor), also has a built-in stop token
- coroutines
- modules -- still not available in g++ 13.1
- concepts -- templates becoming easier each time
- `std::barrier` for thread synchronisation (like `std::latch` but reusable)

### C++17

- Structured bindings -- hard to go back when you've used them
- Execution policy -- slow to be supported but an interesting option for parallelising existing code
- `std::filesystem` -- from Boost
- `std::string_view`
- `std::clamp`
- `[[maybe_unused]]`
- `<string_view>`

Also see [cppreference](https://en.cppreference.com/w/cpp/17).

### C++14

C++14 is an extension and improvement of C++11.

- Binary literals: `0b1111000`
- Return type deduction: `auto` return type
- Generic lambda expressions: `auto` in lambda parameters
- Variable templates: `template <class T> constexpr T bins = T{24'576};`
- `decltype(auto)`

### C++11

- Range-based for loops
- Brace initialisers
- `constexpr`

