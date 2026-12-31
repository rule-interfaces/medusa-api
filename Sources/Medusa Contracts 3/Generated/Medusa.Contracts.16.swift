public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts3.Admin.PriceLists.Prices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.CreateQuery,
                _ request: MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminPriceListBatchResponse
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Prices.Batch: HTTP.Interface {}

extension MedusaContracts3.Admin.PriceLists.Prices.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/price-lists"
        \.id
        "prices/batch"
        HTTP.Query.form(MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.PriceLists.Prices.Batch {
    public enum Request {}
}

extension MedusaContracts3.Admin.PriceLists.Prices.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Prices.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var create: [MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create.CreateValue]?
        public var update: [MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create.Update]?
        public var delete: [String]?

        public init(
            create: [MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create.CreateValue]? = nil,
            update: [MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create.Update]? = nil,
            delete: [String]? = nil
        ) {
            self.create = create
            self.update = update
            self.delete = delete
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateValue: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var amount: Double
        public var variantId: String
        public var minQuantity: Double?
        public var maxQuantity: Double?
        public var rules: JSON?

        public init(currencyCode: String, amount: Double, variantId: String, minQuantity: Double? = nil, maxQuantity: Double? = nil, rules: JSON? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
            self.variantId = variantId
            self.minQuantity = minQuantity
            self.maxQuantity = maxQuantity
            self.rules = rules
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var variantId: String
        public var currencyCode: String?
        public var amount: Double?
        public var minQuantity: Double?
        public var maxQuantity: Double?
        public var rules: JSON?

        public init(id: String, variantId: String, currencyCode: String? = nil, amount: Double? = nil, minQuantity: Double? = nil, maxQuantity: Double? = nil, rules: JSON? = nil) {
            self.id = id
            self.variantId = variantId
            self.currencyCode = currencyCode
            self.amount = amount
            self.minQuantity = minQuantity
            self.maxQuantity = maxQuantity
            self.rules = rules
        }
    }
}
