## C++ function parameters

For simple readonly types pass by const value.

```cpp
void func(const int p) {
}
```

For complex readonly types pass by const reference.

```cpp
void func(const big_type& p) {
}
```

For complex readonly types pass by const reference.

```cpp
void func(const big_type& p) {
}
```

If the first thing you do is make a copy, pass by value.

```cpp
void func(int p) {
}
```

If you want to modify the _caller's_ copy, pass by refernce.

```cpp
void func(int& p) {
}
```

### class or struct?

For plain old data use a struct.

```cpp
struct A {
  // public: -- implicit
  int x_;
};
```

If the data contains an invariant -- i.e., not all values are valid -- use a class.

```cpp
class B {
  private:
  int x_; // must be between 0-1000
};
```

