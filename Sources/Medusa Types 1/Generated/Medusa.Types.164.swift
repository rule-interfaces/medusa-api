public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFulfillmentProviderOption: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isReturn: Bool

        public init(id: String, isReturn: Bool) {
            self.id = id
            self.isReturn = isReturn
        }
    }
}
