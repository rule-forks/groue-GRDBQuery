# groue-GRDBQuery

A fork of [groue/GRDBQuery](https://github.com/groue/GRDBQuery) 0.11.0: its API over rule.codes' packages. Not affiliated with groue.

The original is the work of groue, under the MIT licence, and is available at the link above. Its code in this fork keeps that licence and its notice (`LICENSE-MIT`). rule.codes' own code is under the AGPL 3.0 only, so the package as a whole is under the AGPL 3.0 (`LICENSE`), or under the [commercial licence](https://rule.codes/licence), which is not on sale yet.

The API of [GRDBQuery](https://github.com/groue/GRDBQuery) 0.11.0. The code is the original's, unchanged. Its one dependency is [groue-GRDB.swift](https://github.com/rule-forks/groue-GRDB.swift), the fork of GRDB.swift, in place of GRDB.swift itself. Its use is to a project that already takes that fork: GRDBQuery then stands on the same GRDB as the rest of the project, with no mirror for GRDBQuery.

Code that is written against GRDBQuery builds against this package when its manifest changes the lines below. The module and the product are still `GRDBQuery`.

```swift
// The original
.package(url: "https://github.com/groue/GRDBQuery", from: "0.11.0")
.product(name: "GRDBQuery", package: "GRDBQuery")

// This fork
.package(url: "https://github.com/rule-forks/groue-GRDBQuery", branch: "main")
.product(name: "GRDBQuery", package: "groue-GRDBQuery")
```

A project that uses GRDB beside GRDBQuery takes the GRDB fork too, as its README says:

```swift
.package(url: "https://github.com/rule-forks/groue-GRDB.swift", branch: "main")
.product(name: "GRDB", package: "groue-GRDB.swift")
```

It needs Swift 6.4, and Apple's platforms only, as the original does. The manifest also declares at least version 27 for each platform, because the GRDB fork does; an app with an older minimum stays on the original:

```swift
platforms: [.macOS("27.0"), .iOS("27.0")]
```

SwiftPM names a package by the last part of its URL, so the `package:` name changes in every product the manifest takes from it. Where another dependency still takes `https://github.com/groue/GRDBQuery` or `https://github.com/groue/GRDB.swift`, the root package also sets a mirror for each, and SwiftPM fetches the fork in its place. SwiftPM reads an address with `.git` at its end as another one, so set the line that the other dependency writes, or both:

```sh
swift package config set-mirror --original https://github.com/groue/GRDBQuery --mirror https://github.com/rule-forks/groue-GRDBQuery
swift package config set-mirror --original https://github.com/groue/GRDB.swift --mirror https://github.com/rule-forks/groue-GRDB.swift
```

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. No rule.codes package depends on this one.

The original's demo apps are left out, because they take the original GRDB.

## What is kept from GRDBQuery 0.11.0

- `Sources/GRDBQuery`: rule.codes has no replacement for GRDBQuery's property wrappers and its `Queryable` protocols, so the original's code is the fork.

## Notice

The names, documentation, tests and code of GRDBQuery are Gwendal Roué's, under the MIT licence in `LICENSE-MIT`.

## License

- rule.codes' own code: the AGPL 3.0 only (`LICENSE`), or the [commercial licence](https://rule.codes/licence), which is not on sale yet.
- The original's code: the MIT licence (`LICENSE-MIT`).

## The original's README

What follows is the README of GRDBQuery 0.11.0, unchanged. Its installation section is about the original package.

# GRDBQuery

**Latest release**: March 15, 2025 • [version 0.11.0](https://github.com/groue/GRDBQuery/tree/0.11.0) • [CHANGELOG](CHANGELOG.md)

**Requirements**: iOS 14.0+ / macOS 11+ / tvOS 14.0+ / watchOS 7.0+ &bull; Swift 6+ / Xcode 16+

📖 **[Documentation]**

---

GRDBQuery helps SwiftUI applications access a local SQLite database through [GRDB] and the SwiftUI environment.

It comes in two flavors:

- The `@Query` property wrapper allows SwiftUI views to directly read and observe the database:

    ```swift
    /// Displays an always up-to-date list of database players.
    struct PlayerList: View {
        @Query(PlayersRequest()) var players: [Player]
        
        var body: some View {
            List(players) { player in Text(player.name) }
        }
    }
    ```

- The `@EnvironmentStateObject` property wrapper helps building `ObservableObject` models from the SwiftUI environment:

    ```swift
    /// Displays an always up-to-date list of database players.
    struct PlayerList: View {
        @EnvironmentStateObject var model: PlayerListModel = []
        
        init() {
            _model = EnvironmentStateObject { env in
                PlayerListModel(databaseContext: env.databaseContext)
            }
        }
        
        var body: some View {
            List(model.players) { player in Text(player.name) }
        }
    }
    ```

Both techniques can be used in a single application, so that developers can run quick experiments, build versatile previews, and also apply strict patterns and conventions. Pick `@Query`, or `@EnvironmentStateObject`, depending on your needs!

## Documentation

Learn how to use `@Query` and `@EnvironmentStateObject` in the **[Documentation]**.

Check out the **[GRDBQuery demo apps]**, and the **[GRDB demo apps]** for various examples.

## Thanks

🙌 `@Query` was vastly inspired from [Core Data and SwiftUI](https://davedelong.com/blog/2021/04/03/core-data-and-swiftui/) by [@davedelong](https://github.com/davedelong), with [a critical improvement](https://github.com/groue/GRDB.swift/pull/955) contributed by [@steipete](https://github.com/steipete), and enhancements inspired by conversations with [@stephencelis](https://github.com/stephencelis). Many thanks to all of you!


[GRDB]: http://github.com/groue/GRDB.swift
[GRDB demo apps]: https://github.com/groue/GRDB.swift/tree/master/Documentation/DemoApps
[Documentation]: https://swiftpackageindex.com/groue/GRDBQuery/documentation
[GRDBQuery demo apps]: Documentation
