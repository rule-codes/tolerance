# tolerance

Use this package when you need to decide whether two floating-point values are close enough to count as equal, for example when comparing computed results against expected ones.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/tolerance", branch: "main")`
- `.product(name: "Tolerance", package: "tolerance")`
- `.product(name: "Tolerance Test Support", package: "tolerance")`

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

### Tolerance_Test_Support

- `Tolerance.Laws` (enum)

## Laws

- `Tolerance.Laws.bound(_:_:_:)`
- `Tolerance.Laws.exactness(_:_:)`
- `Tolerance.Laws.exceptions(_:_:)`
- `Tolerance.Laws.overflow(_:_:_:)`
- `Tolerance.Laws.symmetry(_:_:_:)`
- `Tolerance.Laws.validation(absolute:relative:)`
