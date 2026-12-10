public import Skip

extension Skip where Kept: ~Copyable & ~Escapable, Dropped: ~Copyable & ~Escapable {

    @frozen
    public enum Laws {}
}

extension Skip.Laws where Kept: ~Escapable, Dropped: ~Copyable & ~Escapable {

    @inlinable
    public static func retention(
        _ kept: Kept,
        dropping dropped: consuming Dropped,
        identical: (borrowing Kept, borrowing Kept) -> Bool
    ) -> Bool {
        let result = Skip<Kept, Dropped>()(kept, dropped)
        return identical(result, kept)
    }
}

extension Skip.Laws where Kept: ~Copyable & ~Escapable, Dropped: ~Copyable & ~Escapable {

    @inlinable
    public static func destruction(
        _ kept: consuming Kept,
        dropping dropped: consuming Dropped,
        destroyed: () -> Int
    ) -> Bool {
        let before = destroyed()
        _ = Skip<Kept, Dropped>()(kept, dropped)
        return destroyed() == before + 1
    }

    @inlinable
    public static func equality() -> Bool {
        Skip<Kept, Dropped>() == Skip<Kept, Dropped>()
    }

    @inlinable
    public static func hashing() -> Bool {
        Skip<Kept, Dropped>().hashValue == Skip<Kept, Dropped>().hashValue
    }
}
