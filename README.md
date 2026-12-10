# tolerance

Use this package when you need to decide whether two floating-point values are close enough to count as equal, for example when comparing computed results against expected ones.

Class: atom.

## Products

- `Tolerance` (library)
- `Tolerance Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Tolerance

- `Tolerance` (struct)
- `Tolerance.Error` (enum)

## Laws

- `Tolerance.Laws.bound(_:_:_:)`
- `Tolerance.Laws.exactness(_:_:)`
- `Tolerance.Laws.exceptions(_:_:)`
- `Tolerance.Laws.overflow(_:_:_:)`
- `Tolerance.Laws.symmetry(_:_:_:)`
- `Tolerance.Laws.validation(absolute:relative:)`
