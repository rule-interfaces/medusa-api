public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreReturnItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var quantity: Double
        public var receivedQuantity: Double
        public var damagedQuantity: Double
        public var itemId: String
        public var returnId: String
        public var reasonId: String?
        public var note: String?
        public var metadata: JSON?

        public init(
            id: String,
            quantity: Double,
            receivedQuantity: Double,
            damagedQuantity: Double,
            itemId: String,
            returnId: String,
            reasonId: String? = nil,
            note: String? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.quantity = quantity
            self.receivedQuantity = receivedQuantity
            self.damagedQuantity = damagedQuantity
            self.itemId = itemId
            self.returnId = returnId
            self.reasonId = reasonId
            self.note = note
            self.metadata = metadata
        }
    }
}
