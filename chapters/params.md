## C++ function parameters

For simple readonly types, pass by const value.

```cpp
void func(const int p) {
}
```

For complex readonly types, pass by const reference.

```cpp
void func(const big_type& p) {
}
```

If the first thing you do is make a copy, pass by non-const value.

```cpp
void func(int p) {
}
```

If you want to modify the _caller's_ copy, pass by non-const reference.

```cpp
void func(int& p) {
}
```

### class or struct?
{What is the difference between a class and struct in C++?}

For plain old data, use a struct. Similarly for memory-mapped data (you don't want vtables getting in the way.)

```cpp
struct A {
  // public: <-- default for structs
  int x_;
};
```

If the data are constrained by an invariant -- i.e., not all values are valid -- use a class.

```cpp
class B {
  private: // <-- default for classes
  int x_; // must be between 0-1000
};
```

