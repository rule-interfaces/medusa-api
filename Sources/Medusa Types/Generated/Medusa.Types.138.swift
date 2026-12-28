public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminShippingOption: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var priceType: Medusa.AdminShippingOption.PriceType
        public var serviceZoneId: String
        public var serviceZone: JSON
        public var providerId: String
        public var provider: Medusa.AdminFulfillmentProvider
        public var shippingOptionTypeId: String
        public var type: Medusa.AdminShippingOptionType
        public var shippingProfileId: String
        public var shippingProfile: Medusa.AdminShippingProfile
        public var rules: [Medusa.AdminShippingOptionRule]
        public var prices: [Medusa.AdminShippingOptionPrice]
        public var data: JSON
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            name: String,
            priceType: Medusa.AdminShippingOption.PriceType,
            serviceZoneId: String,
            serviceZone: JSON,
            providerId: String,
            provider: Medusa.AdminFulfillmentProvider,
            shippingOptionTypeId: String,
            type: Medusa.AdminShippingOptionType,
            shippingProfileId: String,
            shippingProfile: Medusa.AdminShippingProfile,
            rules: [Medusa.AdminShippingOptionRule],
            prices: [Medusa.AdminShippingOptionPrice],
            data: JSON,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.name = name
            self.priceType = priceType
            self.serviceZoneId = serviceZoneId
            self.serviceZone = serviceZone
            self.providerId = providerId
            self.provider = provider
            self.shippingOptionTypeId = shippingOptionTypeId
            self.type = type
            self.shippingProfileId = shippingProfileId
            self.shippingProfile = shippingProfile
            self.rules = rules
            self.prices = prices
            self.data = data
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}

extension Medusa.AdminShippingOption.PriceType {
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

extension Medusa.AdminShippingOption {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case calculated
        case flat
        case other(String)
    }
}
