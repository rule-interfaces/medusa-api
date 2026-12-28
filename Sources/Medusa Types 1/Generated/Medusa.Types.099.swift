public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminAddReturnItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var quantity: Double
        public var description: String?
        public var internalNote: String?
        public var metadata: JSON?

        public init(id: String, quantity: Double, description: String? = nil, internalNote: String? = nil, metadata: JSON? = nil) {
            self.id = id
            self.quantity = quantity
            self.description = description
            self.internalNote = internalNote
            self.metadata = metadata
        }
    }
}
