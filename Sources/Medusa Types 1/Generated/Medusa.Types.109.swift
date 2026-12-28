public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateFlatRateShippingOption: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var serviceZoneId: String
        public var shippingProfileId: String
        public var priceType: Medusa.AdminCreateFlatRateShippingOption.PriceType
        public var providerId: String
        public var prices: [Medusa.AdminCreateFlatRateShippingOption.Prices]
        public var data: JSON?
        public var type: Medusa.AdminCreateShippingOptionType?
        public var typeId: String?
        public var rules: [Medusa.AdminCreateShippingOptionRule]?
        public var metadata: JSON?

        public init(
            name: String,
            serviceZoneId: String,
            shippingProfileId: String,
            priceType: Medusa.AdminCreateFlatRateShippingOption.PriceType,
            providerId: String,
            prices: [Medusa.AdminCreateFlatRateShippingOption.Prices],
            data: JSON? = nil,
            type: Medusa.AdminCreateShippingOptionType? = nil,
            typeId: String? = nil,
            rules: [Medusa.AdminCreateShippingOptionRule]? = nil,
            metadata: JSON? = nil
        ) {
            self.name = name
            self.serviceZoneId = serviceZoneId
            self.shippingProfileId = shippingProfileId
            self.priceType = priceType
            self.providerId = providerId
            self.prices = prices
            self.data = data
            self.type = type
            self.typeId = typeId
            self.rules = rules
            self.metadata = metadata
        }
    }
}

extension Medusa.AdminCreateFlatRateShippingOption.PriceType {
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

extension Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode.Rules.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gt": .gt
            case "lt": .lt
            case "eq": .eq
            case "lte": .lte
            case "gte": .gte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gt: "gt"
        case .lt: "lt"
        case .eq: "eq"
        case .lte: "lte"
        case .gte: "gte"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode.Rules {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gt
        case lt
        case eq
        case lte
        case gte
        case other(String)
    }
}

extension Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var `operator`: Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode.Rules.Operator
        public var value: Double

        public init(attribute: String, operator: Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode.Rules.Operator, value: Double) {
            self.attribute = attribute
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId.Rules.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gt": .gt
            case "lt": .lt
            case "eq": .eq
            case "lte": .lte
            case "gte": .gte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gt: "gt"
        case .lt: "lt"
        case .eq: "eq"
        case .lte: "lte"
        case .gte: "gte"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId.Rules {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gt
        case lt
        case eq
        case lte
        case gte
        case other(String)
    }
}

extension Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var `operator`: Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId.Rules.Operator
        public var value: Double

        public init(attribute: String, operator: Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId.Rules.Operator, value: Double) {
            self.attribute = attribute
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Medusa.AdminCreateFlatRateShippingOption.Prices {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["currency_code", "amount"]) { return .currencyCode(try Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode.coder.parse(json: json)) }
                if json.isObject && Medusa.has(json, ["region_id", "amount"]) { return .regionId(try Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .currencyCode(let value): try Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode.coder.json(value)
                case .regionId(let value): try Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.AdminCreateFlatRateShippingOption.Prices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrencyCode: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var amount: Double
        public var rules: [Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode.Rules]?

        public init(currencyCode: String, amount: Double, rules: [Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode.Rules]? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
            self.rules = rules
        }
    }
}

extension Medusa.AdminCreateFlatRateShippingOption.Prices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegionId: Hashable, Sendable, JSON.Coded {
        public var regionId: String
        public var amount: Double
        public var rules: [Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId.Rules]?

        public init(regionId: String, amount: Double, rules: [Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId.Rules]? = nil) {
            self.regionId = regionId
            self.amount = amount
            self.rules = rules
        }
    }
}

extension Medusa.AdminCreateFlatRateShippingOption {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flat
        case calculated
        case other(String)
    }
}

extension Medusa.AdminCreateFlatRateShippingOption {
    public enum Prices: Hashable, Sendable, JSON.Coded {
        indirect case currencyCode(Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode)
        indirect case regionId(Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId)
        case other(JSON)
    }
}
