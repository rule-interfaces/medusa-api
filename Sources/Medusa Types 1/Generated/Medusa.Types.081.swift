public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductVariantInventoryBatchResponse: Hashable, Sendable, JSON.Coded {
        public var created: Medusa.AdminProductVariantInventoryBatchResponse.Created
        public var updated: Medusa.AdminProductVariantInventoryBatchResponse.Updated
        public var deleted: Medusa.AdminProductVariantInventoryBatchResponse.Deleted

        public init(
            created: Medusa.AdminProductVariantInventoryBatchResponse.Created,
            updated: Medusa.AdminProductVariantInventoryBatchResponse.Updated,
            deleted: Medusa.AdminProductVariantInventoryBatchResponse.Deleted
        ) {
            self.created = created
            self.updated = updated
            self.deleted = deleted
        }
    }
}

extension Medusa.AdminProductVariantInventoryBatchResponse.Created {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["Product", "Inventory"]) { return .adminProductVariantInventoryLink(try Medusa.AdminProductVariantInventoryLink.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Medusa.AdminProductVariantInventoryLink.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminProductVariantInventoryLink(let value): try Medusa.AdminProductVariantInventoryLink.coder.json(value)
                case .list(let value): try JSON.Array(Medusa.AdminProductVariantInventoryLink.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.AdminProductVariantInventoryBatchResponse.Updated {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["Product", "Inventory"]) { return .adminProductVariantInventoryLink(try Medusa.AdminProductVariantInventoryLink.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Medusa.AdminProductVariantInventoryLink.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminProductVariantInventoryLink(let value): try Medusa.AdminProductVariantInventoryLink.coder.json(value)
                case .list(let value): try JSON.Array(Medusa.AdminProductVariantInventoryLink.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.AdminProductVariantInventoryBatchResponse.Deleted {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["Product", "Inventory"]) { return .adminProductVariantInventoryLink(try Medusa.AdminProductVariantInventoryLink.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Medusa.AdminProductVariantInventoryLink.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminProductVariantInventoryLink(let value): try Medusa.AdminProductVariantInventoryLink.coder.json(value)
                case .list(let value): try JSON.Array(Medusa.AdminProductVariantInventoryLink.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.AdminProductVariantInventoryBatchResponse {
    public enum Created: Hashable, Sendable, JSON.Coded {
        indirect case adminProductVariantInventoryLink(Medusa.AdminProductVariantInventoryLink)
        indirect case list([Medusa.AdminProductVariantInventoryLink])
        case other(JSON)
    }
}

extension Medusa.AdminProductVariantInventoryBatchResponse {
    public enum Updated: Hashable, Sendable, JSON.Coded {
        indirect case adminProductVariantInventoryLink(Medusa.AdminProductVariantInventoryLink)
        indirect case list([Medusa.AdminProductVariantInventoryLink])
        case other(JSON)
    }
}

extension Medusa.AdminProductVariantInventoryBatchResponse {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        indirect case adminProductVariantInventoryLink(Medusa.AdminProductVariantInventoryLink)
        indirect case list([Medusa.AdminProductVariantInventoryLink])
        case other(JSON)
    }
}
