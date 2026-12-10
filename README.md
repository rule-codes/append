# append

Use this package when an algorithm needs to grow an accumulated value one element at a time without knowing how to: a parser or builder takes an Append witness and calls it with the value built so far and the next piece.

Class: atom.

## Products

- `Append` (library)
- `Append Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Append

- `Append` (struct)

## Laws

- `Append.Laws.forwarding(_:_:_:)`
- `Append.Laws.tuple(_:_:_:)`
