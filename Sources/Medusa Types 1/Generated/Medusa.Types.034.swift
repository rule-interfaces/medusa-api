public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateFulfillmentItem: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var sku: String
        public var quantity: Double
        public var barcode: String
        public var lineItemId: String?
        public var inventoryItemId: String?

        public init(title: String, sku: String, quantity: Double, barcode: String, lineItemId: String? = nil, inventoryItemId: String? = nil) {
            self.title = title
            self.sku = sku
            self.quantity = quantity
            self.barcode = barcode
            self.lineItemId = lineItemId
            self.inventoryItemId = inventoryItemId
        }
    }
}
