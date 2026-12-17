# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project overview

ZenSwift is a small, dependency-free Swift library: a collection of extensions
of the Swift standard library / Foundation and a few lightweight wrappers.

- Distribution: **Swift Package Manager only** (CocoaPods support was dropped — do not add a podspec).
- Swift tools version: **6.4**, language mode: **Swift 6** (strict concurrency checking is on).
- Platforms: iOS 26+, tvOS 26+, macOS 26+, watchOS 26+.
- Product: a single **static** library `ZenSwift`.
- Only `Foundation` is imported. No UIKit/AppKit/SwiftUI — the code must compile on every supported platform.

## Layout

```
Package.swift                 SPM manifest (target path: Sources/, tests: Tests/)
Sources/
  Extensions/<Type>/<Type>+<Feature>.swift   extensions of stdlib / Foundation types
  Wrappers/                                  standalone types
    Reference/        Reference<T> (class box), ReferenceBox<T> (copy-on-write box)
    Serialization/    AnyCodable, AnyDecodable, AnyEncodable + internal shared protocols
    Weak/, Unowned/   Weak<T>, Unowned<T> and helpers on arrays of them
Tests/ZenSwiftTests.swift     XCTest target (currently empty)
```

## Build & test

```bash
swift build
swift test
# every platform must compile, not only macOS:
xcodebuild -scheme ZenSwift -destination 'generic/platform=iOS' build
xcodebuild -scheme ZenSwift -destination 'generic/platform=tvOS' build
xcodebuild -scheme ZenSwift -destination 'generic/platform=watchOS' build
```

After code changes, build and run the tests to verify them; the build must stay free of warnings.

## Conventions

### Files and naming
- One feature per file, named `<ExtendedType>+<Feature>.swift`, placed in `Sources/Extensions/<ExtendedType>/`.
- New standalone types go to `Sources/Wrappers/<Name>/`.
- Every file starts with `import Foundation`.

### Code style
- Indent with **tabs**.
- Public extensions are declared as `public extension Type { ... }` with a blank line
  after the opening brace and before the closing brace.
- Long calls are split one argument per line (see existing files).
- Group declarations with `// MARK: - <Section>` comments (`Stored Properties`, `Life Cycle`, protocol names).
- Prefer implicit returns for single-expression bodies.

### Public API
- The library is consumed by other projects: **do not rename, remove or change signatures/behaviour
  of public declarations** unless explicitly requested. Additive changes are fine.
- Everything meant for consumers must be `public`.
- Keep the code compatible with Swift 6 strict concurrency: no mutable global/static stored state,
  no `@unchecked Sendable` without a justification.
- Public value types are marked `Sendable` when it is logically safe
  (conditionally — `where T: Sendable` — for generic wrappers).

### Documentation
Every public declaration has a `///` doc comment (no `/** */` blocks) in the following order:

````swift
/// One-sentence summary of what the declaration returns or does.
///
/// Optional discussion: edge cases, `nil` results, complexity, preconditions.
///
/// ```swift
/// [1, 2, 3, 4, 5].chunked(into: 2) // [[1, 2], [3, 4], [5]]
/// ```
///
/// - Parameter size: Description of the single parameter.
/// - Returns: Description of the result.
func chunked(into size: Int) -> [[Element]]
````

- Use `- Parameters:` with an indented list (`///   - name: ...`) when there is more than one parameter.
- Use `- Throws:` for throwing APIs, `- Precondition:` / `- Warning:` for crash conditions.
- Code examples use fenced ```` ```swift ```` blocks; the results in examples must be correct.
- Refer to code with backticks (`nil`, `true`, `Int`), write "a Boolean value" for `Bool` results.
- Members that implement standard protocol requirements (`==`, `hash(into:)`, `description`,
  `init(from:)`, `encode(to:)`, literal initializers) inherit their documentation and need no comment.

## Repository rules
- Do not commit, push, tag or create branches unless the maintainer explicitly asks; leave changes in the working tree for review.
- `LICENSE` intentionally has no year in the copyright line.
