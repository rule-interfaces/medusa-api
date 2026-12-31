public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFulfillmentProvider: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isEnabled: Bool

        public init(id: String, isEnabled: Bool) {
            self.id = id
            self.isEnabled = isEnabled
        }
    }
}
