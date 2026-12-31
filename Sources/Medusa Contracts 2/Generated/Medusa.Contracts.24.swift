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
public import Medusa_Types_2

extension MedusaContracts2.Admin.Exchanges.Outbound {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.CreateQuery,
                _ request: MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse
            func update(
                id: String,
                actionId: String,
                _ query: MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.UpdateQuery,
                _ request: MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse
            func delete(id: String, actionId: String, _ query: MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.DeleteQuery) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items: HTTP.Interface {}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/exchanges"
        \.id
        "outbound/items"
        HTTP.Query.form(MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/exchanges"
        \.id
        "outbound/items"
        \.actionId
        HTTP.Query.form(MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/exchanges"
        \.id
        "outbound/items"
        \.actionId
        HTTP.Query.form(MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.DeleteQuery.self)
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items {
    public enum Request {}
}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Create.Items]?

        public init(items: [MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Create.Items]? = nil) {
            self.items = items
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var quantity: Double?
        public var internalNote: String?

        public init(quantity: Double? = nil, internalNote: String? = nil) {
            self.quantity = quantity
            self.internalNote = internalNote
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var variantId: String
        public var quantity: Double
        public var unitPrice: Double?
        public var internalNote: String?
        public var allowBackorder: Bool?
        public var metadata: JSON?

        public init(variantId: String, quantity: Double, unitPrice: Double? = nil, internalNote: String? = nil, allowBackorder: Bool? = nil, metadata: JSON? = nil) {
            self.variantId = variantId
            self.quantity = quantity
            self.unitPrice = unitPrice
            self.internalNote = internalNote
            self.allowBackorder = allowBackorder
            self.metadata = metadata
        }
    }
}
