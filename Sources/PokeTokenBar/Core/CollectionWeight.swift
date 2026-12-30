/// Duplicate reduction for species selection. The minimum of 1 keeps every candidate selectable.
enum CollectionWeight {
    static func adjusted(_ weight: Int, isCollected: Bool) -> Int {
        isCollected ? max(1, weight / 4) : max(1, weight)
    }
}
