public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCartShippingOption: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var priceType: Medusa.StoreCartShippingOption.PriceType
        public var serviceZoneId: String
        public var providerId: String
        public var provider: Medusa.StoreCartShippingOption.Provider
        public var type: Medusa.StoreCartShippingOption.TypeValue
        public var shippingProfileId: String
        public var amount: Double
        public var data: JSON
        public var prices: [Medusa.StorePrice]
        public var calculatedPrice: Medusa.StoreCalculatedPrice
        public var insufficientInventory: Bool

        public init(
            id: String,
            name: String,
            priceType: Medusa.StoreCartShippingOption.PriceType,
            serviceZoneId: String,
            providerId: String,
            provider: Medusa.StoreCartShippingOption.Provider,
            type: Medusa.StoreCartShippingOption.TypeValue,
            shippingProfileId: String,
            amount: Double,
            data: JSON,
            prices: [Medusa.StorePrice],
            calculatedPrice: Medusa.StoreCalculatedPrice,
            insufficientInventory: Bool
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
        }
    }
}

extension Medusa.StoreCartShippingOption.PriceType {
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

extension Medusa.StoreCartShippingOption {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flat
        case calculated
        case other(String)
    }
}

extension Medusa.StoreCartShippingOption {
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

extension Medusa.StoreCartShippingOption {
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
