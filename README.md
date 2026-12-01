# append

Use this package when an algorithm needs to grow an accumulated value one element at a time without knowing how to: a parser or builder takes an `Append` witness and calls it with the value built so far and the next piece. Start from `Append`. Write the closure yourself to append into an array, a string, a noncopyable value, or a span-borrowing result that may fail. Use the argument-free tuple initializer when the accumulated value is a tuple that should widen by one element at each step.

## Laws

- The tuple witness keeps every element of the accumulated tuple in its position and places `next` last.
