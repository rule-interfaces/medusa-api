public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreShippingOptionListResponse: Hashable, Sendable, JSON.Coded {
        public var shippingOptions: [Medusa.StoreShippingOptionListResponse.ShippingOptions]

        public init(shippingOptions: [Medusa.StoreShippingOptionListResponse.ShippingOptions]) {
            self.shippingOptions = shippingOptions
        }
    }
}

extension Medusa.StoreShippingOptionListResponse.ShippingOptions.PriceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flat": .flat
            case "calculated": .calculated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flat: "flat"
        case .calculated: "calculated"
        case .other(let value): value
        }
    }
}

extension Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone.FulfillmentSet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var address: Medusa.StoreFulfillmentAddress

        public init(id: String, address: Medusa.StoreFulfillmentAddress) {
            self.id = id
            self.address = address
        }
    }
}

extension Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentSet: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var location: Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone.FulfillmentSet.Location

        public init(id: String, type: String, location: Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone.FulfillmentSet.Location) {
            self.id = id
            self.type = type
            self.location = location
        }
    }
}

extension Medusa.StoreShippingOptionListResponse.ShippingOptions {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flat
        case calculated
        case other(String)
    }
}

extension Medusa.StoreShippingOptionListResponse.ShippingOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isEnabled: Bool

        public init(id: String, isEnabled: Bool) {
            self.id = id
            self.isEnabled = isEnabled
        }
    }
}

extension Medusa.StoreShippingOptionListResponse.ShippingOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var description: String
        public var code: String

        public init(id: String, label: String, description: String, code: String) {
            self.id = id
            self.label = label
            self.description = description
            self.code = code
        }
    }
}

extension Medusa.StoreShippingOptionListResponse.ShippingOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceZone: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var fulfillmentSetId: String
        public var fulfillmentSet: Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone.FulfillmentSet

        public init(id: String, fulfillmentSetId: String, fulfillmentSet: Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone.FulfillmentSet) {
            self.id = id
            self.fulfillmentSetId = fulfillmentSetId
            self.fulfillmentSet = fulfillmentSet
        }
    }
}

extension Medusa.StoreShippingOptionListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingOptions: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var priceType: Medusa.StoreShippingOptionListResponse.ShippingOptions.PriceType
        public var serviceZoneId: String
        public var providerId: String
        public var provider: Medusa.StoreShippingOptionListResponse.ShippingOptions.Provider
        public var type: Medusa.StoreShippingOptionListResponse.ShippingOptions.TypeValue
        public var shippingProfileId: String
        public var amount: Double
        public var data: JSON
        public var prices: [Medusa.StorePrice]
        public var calculatedPrice: Medusa.StoreCalculatedPrice
        public var insufficientInventory: Bool
        public var serviceZone: Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone

        @inline(never)
        public init(
            id: String,
            name: String,
            priceType: Medusa.StoreShippingOptionListResponse.ShippingOptions.PriceType,
            serviceZoneId: String,
            providerId: String,
            provider: Medusa.StoreShippingOptionListResponse.ShippingOptions.Provider,
            type: Medusa.StoreShippingOptionListResponse.ShippingOptions.TypeValue,
            shippingProfileId: String,
            amount: Double,
            data: JSON,
            prices: [Medusa.StorePrice],
            calculatedPrice: Medusa.StoreCalculatedPrice,
            insufficientInventory: Bool,
            serviceZone: Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone
        ) {
            self.id = id
            self.name = name
            self.priceType = priceType
            self.serviceZoneId = serviceZoneId
            self.providerId = providerId
            self.provider = provider
            self.type = type
            self.shippingProfileId = shippingProfileId
            self.amount = amount
            self.data = data
            self.prices = prices
            self.calculatedPrice = calculatedPrice
            self.insufficientInventory = insufficientInventory
            self.serviceZone = serviceZone
        }
    }
}
