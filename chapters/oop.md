## Object-oriented programming
{Describe object-oriented programming}

### Polymorphism
{Describe the types of polymorphism}

### Virtual destructors
A standard question at interviews! A very nuanced feature of OOP in C++ and you can now test this with type traits.

{In C++, when should destructors be declared virtual?}

### Virtual function specifier
> The virtual specifier specifies that a non-static member function is virtual
> and supports dynamic dispatch. It may only appear in the decl-specifier-seq
> of the initial declaration of a non-static member function (i.e., when it is
> declared in the class definition).

### Virtual tables
A non-virtual class has a size of 1 because in C++ classes can’t have zero size.

A virtual class has a size of 8 on a 64-bit machine because there’s a hidden pointer inside it pointing to a vtable. vtables are static translation tables, created for each virtual-class.

### RAII
{Describe RAII}

