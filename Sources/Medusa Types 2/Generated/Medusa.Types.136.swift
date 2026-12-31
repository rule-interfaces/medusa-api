public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminApplicationMethod: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var promotion: JSON?
        public var targetRules: [Medusa.AdminPromotionRule]?
        public var buyRules: [Medusa.AdminPromotionRule]?
        public var type: Medusa.AdminApplicationMethod.TypeValue?
        public var targetType: Medusa.AdminApplicationMethod.TargetType?
        public var allocation: Medusa.AdminApplicationMethod.Allocation?
        public var value: Double?
        public var currencyCode: String?
        public var maxQuantity: Double?
        public var buyRulesMinQuantity: Double?
        public var applyToQuantity: Double?
        public var targetSelectionStrategy: Medusa.AdminApplicationMethod.TargetSelectionStrategy?
        public var lineItemMinQuantity: Double?

        public init(
            id: String,
            promotion: JSON? = nil,
            targetRules: [Medusa.AdminPromotionRule]? = nil,
            buyRules: [Medusa.AdminPromotionRule]? = nil,
            type: Medusa.AdminApplicationMethod.TypeValue? = nil,
            targetType: Medusa.AdminApplicationMethod.TargetType? = nil,
            allocation: Medusa.AdminApplicationMethod.Allocation? = nil,
            value: Double? = nil,
            currencyCode: String? = nil,
            maxQuantity: Double? = nil,
            buyRulesMinQuantity: Double? = nil,
            applyToQuantity: Double? = nil,
            targetSelectionStrategy: Medusa.AdminApplicationMethod.TargetSelectionStrategy? = nil,
            lineItemMinQuantity: Double? = nil
        ) {
            self.id = id
            self.promotion = promotion
            self.targetRules = targetRules
            self.buyRules = buyRules
            self.type = type
            self.targetType = targetType
            self.allocation = allocation
            self.value = value
            self.currencyCode = currencyCode
            self.maxQuantity = maxQuantity
            self.buyRulesMinQuantity = buyRulesMinQuantity
            self.applyToQuantity = applyToQuantity
            self.targetSelectionStrategy = targetSelectionStrategy
            self.lineItemMinQuantity = lineItemMinQuantity
        }
    }
}

extension Medusa.AdminApplicationMethod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "percentage": .percentage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .percentage: "percentage"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminApplicationMethod.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "items": .items
            case "shipping_methods": .shippingMethods
            case "order": .order
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .items: "items"
        case .shippingMethods: "shipping_methods"
        case .order: "order"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminApplicationMethod.Allocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "each": .each
            case "across": .across
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .each: "each"
        case .across: "across"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminApplicationMethod.TargetSelectionStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "most_expensive_first": .mostExpensiveFirst
            case "cheapest_first": .cheapestFirst
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mostExpensiveFirst: "most_expensive_first"
        case .cheapestFirst: "cheapest_first"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminApplicationMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case percentage
        case other(String)
    }
}

extension Medusa.AdminApplicationMethod {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case items
        case shippingMethods
        case order
        case other(String)
    }
}

extension Medusa.AdminApplicationMethod {
    public enum Allocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case each
        case across
        case other(String)
    }
}

extension Medusa.AdminApplicationMethod {
    public enum TargetSelectionStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mostExpensiveFirst
        case cheapestFirst
        case other(String)
    }
}
