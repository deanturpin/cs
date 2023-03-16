## C++ standards
Features of note since C++11.

### C++23
From the [presentation](https://www.youtube.com/watch?v=b0NkuoUkv0M) by Marc Gregoire (CppCon 2022).

- Multidimensional array operator: `data[x, y, z]` and `std::mdspan`
- Deducing this -- wtf
- `constevel` -- immediate functions: only execute at compile time
- `uz` literals
- Unicode assigned name
- `std::print` -- not supported in gcc 12.2
- `import std;` -- modules
- New container adapters: `std::flat_map` `std::flat_set`
- A standard coroutine generator defined in `<generator>`
- `basic_string::contains()`
- `.contains` for strings and containers
- `<stack_trace>`
- `std::expected`
- `std::byteswap`
- Extended `constexpr` for `std::optional` and `std::variant`

#### Not implemented yet
- `std::ranges::fold_left`
- `flat_map` -- contiguous map
- `import <iostream>;` -- modules
- `ranges_to<>` -- convert a range to a vector (say)
- `<print>` header

### Ranges and views (part two)
A lot of effort has gone into ranges and views C++23.

#### std::ranges
- `starts_with`
- `shift_left`
- `ranges::to` -- not supported in gcc 12.2
- `find_if`
- `contains`
- `contains_subrange`
- `fold_left`

#### std::views
- `zip`
- `adjacent`
- `pairwise`
- `chunk`
- `slide`
- `chunk_by`
- `join_with`
- `stride` -- take every nth element
- `repeat`
- `iota` -- infinite views may be more performant as no boundary check

### C++20
- Ranges and views -- part one
- `.contains` for maps
- `.starts_with` for strings
- `std::jthread` -- thread you don't have to explicitly join (it's the same as `std::thread` but joins in the destructor), and also has a built-in stop token
- coroutines -- an alternative threading interface
- modules -- seemed like it wasn't good enough in C++20, try again in '23
- concepts -- templates becoming easier each time
- `std::barrier` for thread synchronisation (like `std::latch` but reusable)

### C++17
- Structured bindings -- hard to go back when you've used them
- Execution policy -- slow to be supported but an interesting option for parallelising existing code
- `std::filesystem` -- from Boost
- `std::string_view`
- `std::clamp`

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
- `constexpr` (catching UB)

