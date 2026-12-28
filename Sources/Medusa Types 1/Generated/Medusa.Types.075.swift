public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpdateProductOptionValues: Hashable, Sendable, JSON.Coded {
        public var productOptionId: String
        public var add: [Medusa.AdminUpdateProductOptionValues.Add]?
        public var remove: [String]?
        public var ranks: JSON?

        public init(productOptionId: String, add: [Medusa.AdminUpdateProductOptionValues.Add]? = nil, remove: [String]? = nil, ranks: JSON? = nil) {
            self.productOptionId = productOptionId
            self.add = add
            self.remove = remove
            self.ranks = ranks
        }
    }
}

extension Medusa.AdminUpdateProductOptionValues.Add {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["value"]) { return .object(try Medusa.AdminUpdateProductOptionValues.Add.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Medusa.AdminUpdateProductOptionValues.Add.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.AdminUpdateProductOptionValues.Add {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension Medusa.AdminUpdateProductOptionValues {
    public enum Add: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Medusa.AdminUpdateProductOptionValues.Add.Object)
        case other(JSON)
    }
}
