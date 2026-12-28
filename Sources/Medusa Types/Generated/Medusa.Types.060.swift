public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminSearchIndexListResponse: Hashable, Sendable, JSON.Coded {
        public var searchIndexes: [Medusa.AdminSearchIndex]
        public var enabled: Bool

        public init(searchIndexes: [Medusa.AdminSearchIndex], enabled: Bool) {
            self.searchIndexes = searchIndexes
            self.enabled = enabled
        }
    }
}
