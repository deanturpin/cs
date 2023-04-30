## The rules of code

1. A single file should contain fewer than 20000 lines of code
1. It would be nice if a single routine could fit into 1000 lines of code
1. Ensure comments are ignored by prefixing "todo"
1. Use consistent formatting; even better, don't bother and let clang-format do it
1. Make everything constant, it’s _much_ easier to reason about code when the data are immutable
1. Unit testing is awesome and will almost certainly catch on

### Unit testing

A test is not a unit test if:

- It talks to the database
- It communicates across the network
- It touches the file system
- It can't run at the same time as any of your other unit tests
- You have to do special things to your environment (such as editing config files) to run it.

See the [complete article](https://www.artima.com/weblogs/viewpost.jsp?thread=126923).

