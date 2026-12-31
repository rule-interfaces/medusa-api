public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts3.Admin.Products.Options {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: MedusaContracts3.Admin.Products.Options.Batch.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminProductResponse
        }
    }
}

extension MedusaContracts3.Admin.Products.Options.Batch: HTTP.Interface {}

extension MedusaContracts3.Admin.Products.Options.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products"
        \.id
        "options/batch"
        HTTP.Body.json(MedusaContracts3.Admin.Products.Options.Batch.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.Products.Options.Batch {
    public enum Request {}
}

extension MedusaContracts3.Admin.Products.Options.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var add: [MedusaContracts3.Admin.Products.Options.Batch.Request.Create.Add]?
        public var remove: [String]?
        public var update: [Medusa.AdminUpdateProductOptionValues]?
        public var ranks: JSON?

        public init(
            add: [MedusaContracts3.Admin.Products.Options.Batch.Request.Create.Add]? = nil,
            remove: [String]? = nil,
            update: [Medusa.AdminUpdateProductOptionValues]? = nil,
            ranks: JSON? = nil
        ) {
            self.add = add
            self.remove = remove
            self.update = update
            self.ranks = ranks
        }
    }
}

extension MedusaContracts3.Admin.Products.Options.Batch.Request.Create.Add {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["title", "values"]) { return .adminCreateProductOption(try Medusa.AdminCreateProductOption.coder.parse(json: json)) }
                if json.isObject && Medusa.has(json, ["id", "value_ids"]) { return .adminLinkProductOptionWithValues(try Medusa.AdminLinkProductOptionWithValues.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .adminCreateProductOption(let value): try Medusa.AdminCreateProductOption.coder.json(value)
                case .adminLinkProductOptionWithValues(let value): try Medusa.AdminLinkProductOptionWithValues.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Options.Batch.Request.Create {
    public enum Add: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case adminCreateProductOption(Medusa.AdminCreateProductOption)
        indirect case adminLinkProductOptionWithValues(Medusa.AdminLinkProductOptionWithValues)
        case other(JSON)
    }
}
