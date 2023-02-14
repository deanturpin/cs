## Argument dependent lookup (aka Koenig lookup)
{Describe Koenig lookup}

Notice parameters don't specify a namespace, see [ADL](https://en.cppreference.com/w/cpp/language/adl).

```cpp
#include <iostream>
#include <vector>
#include <iterator>

int main() {

    const std::vector<int> v{1, 2, 3, 4, 5};
    copy(cbegin(v), cend(v), std::ostream_iterator<int>(std::cout, "n"));
}
```

