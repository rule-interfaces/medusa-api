public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateCalculatedShippingOption: Hashable, Sendable, JSON.Coded {
        public var priceType: Medusa.AdminCreateCalculatedShippingOption.PriceType
        public var name: String
        public var serviceZoneId: String
        public var shippingProfileId: String
        public var providerId: String
        public var data: JSON?
        public var type: Medusa.AdminCreateShippingOptionType?
        public var typeId: String?
        public var rules: [Medusa.AdminCreateShippingOptionRule]?
        public var metadata: JSON?

        public init(
            priceType: Medusa.AdminCreateCalculatedShippingOption.PriceType,
            name: String,
            serviceZoneId: String,
            shippingProfileId: String,
            providerId: String,
            data: JSON? = nil,
            type: Medusa.AdminCreateShippingOptionType? = nil,
            typeId: String? = nil,
            rules: [Medusa.AdminCreateShippingOptionRule]? = nil,
            metadata: JSON? = nil
        ) {
            self.priceType = priceType
            self.name = name
            self.serviceZoneId = serviceZoneId
            self.shippingProfileId = shippingProfileId
            self.providerId = providerId
            self.data = data
            self.type = type
            self.typeId = typeId
            self.rules = rules
            self.metadata = metadata
        }
    }
}

extension Medusa.AdminCreateCalculatedShippingOption.PriceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "calculated": .calculated
            case "flat": .flat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .calculated: "calculated"
        case .flat: "flat"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminCreateCalculatedShippingOption {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case calculated
        case flat
        case other(String)
    }
}
