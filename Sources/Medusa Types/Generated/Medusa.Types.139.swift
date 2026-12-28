public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminStockLocation: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var addressId: String
        public var metadata: JSON
        public var address: Medusa.AdminStockLocationAddress?
        public var salesChannels: [Medusa.AdminSalesChannel]?
        public var fulfillmentProviders: [Medusa.AdminFulfillmentProvider]?
        public var fulfillmentSets: [JSON]?

        public init(
            id: String,
            name: String,
            addressId: String,
            metadata: JSON,
            address: Medusa.AdminStockLocationAddress? = nil,
            salesChannels: [Medusa.AdminSalesChannel]? = nil,
            fulfillmentProviders: [Medusa.AdminFulfillmentProvider]? = nil,
            fulfillmentSets: [JSON]? = nil
        ) {
            self.id = id
            self.name = name
            self.addressId = addressId
            self.metadata = metadata
            self.address = address
            self.salesChannels = salesChannels
            self.fulfillmentProviders = fulfillmentProviders
            self.fulfillmentSets = fulfillmentSets
        }
    }
}
