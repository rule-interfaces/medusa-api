public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminLinkProductOptionWithValues: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var valueIds: [String]

        public init(id: String, valueIds: [String]) {
            self.id = id
            self.valueIds = valueIds
        }
    }
}
