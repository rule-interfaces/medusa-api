public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCartPromotion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var code: String?
        public var isAutomatic: Bool?
        public var applicationMethod: Medusa.StoreCartPromotion.ApplicationMethod?

        public init(id: String, code: String? = nil, isAutomatic: Bool? = nil, applicationMethod: Medusa.StoreCartPromotion.ApplicationMethod? = nil) {
            self.id = id
            self.code = code
            self.isAutomatic = isAutomatic
            self.applicationMethod = applicationMethod
        }
    }
}

extension Medusa.StoreCartPromotion.ApplicationMethod.TypeValue {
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

extension Medusa.StoreCartPromotion.ApplicationMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case percentage
        case other(String)
    }
}

extension Medusa.StoreCartPromotion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationMethod: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var type: Medusa.StoreCartPromotion.ApplicationMethod.TypeValue
        public var currencyCode: String

        public init(value: String, type: Medusa.StoreCartPromotion.ApplicationMethod.TypeValue, currencyCode: String) {
            self.value = value
            self.type = type
            self.currencyCode = currencyCode
        }
    }
}
