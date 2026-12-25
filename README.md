# skip

Use this package when you have two values, need to keep one and throw the other away, and the types may be noncopyable or nonescapable.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/skip", branch: "main")`
- `.product(name: "Skip", package: "skip")`
- `.product(name: "Skip Test Support", package: "skip")`

SwiftPM knows a package by the last part of its address, so an app that takes this package, directly or through another, and also wants skiptools/skip must take skiptools/skip as a copy or fork under another name.

## Products

- `Skip` (library)
- `Skip Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Skip

- `Skip` (struct)

### Skip_Test_Support

- `Skip.Laws` (enum)

## Laws

- `Skip.Laws.destruction(_:dropping:destroyed:)`
- `Skip.Laws.equality()`
- `Skip.Laws.hashing()`
- `Skip.Laws.retention(_:dropping:identical:)`
