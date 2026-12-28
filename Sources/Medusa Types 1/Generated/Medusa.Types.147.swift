public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCreateReturnItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var quantity: Double
        public var reasonId: String?
        public var note: String?

        public init(id: String, quantity: Double, reasonId: String? = nil, note: String? = nil) {
            self.id = id
            self.quantity = quantity
            self.reasonId = reasonId
            self.note = note
        }
    }
}
