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

extension MedusaContracts1.Admin.Claims.Inbound {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: MedusaContracts1.Admin.Claims.Inbound.Items.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminClaimReturnPreviewResponse
            func update(id: String, actionId: String, _ request: MedusaContracts1.Admin.Claims.Inbound.Items.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminClaimReturnPreviewResponse
            func delete(id: String, actionId: String, _ query: MedusaContracts1.Admin.Claims.Inbound.Items.Request.DeleteQuery) async throws(Medusa.Failure) -> Medusa.AdminClaimReturnPreviewResponse
        }
    }
}

extension MedusaContracts1.Admin.Claims.Inbound.Items: HTTP.Interface {}

extension MedusaContracts1.Admin.Claims.Inbound.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/claims"
        \.id
        "inbound/items"
        HTTP.Body.json(MedusaContracts1.Admin.Claims.Inbound.Items.Request.Create.self)
    }
}

extension MedusaContracts1.Admin.Claims.Inbound.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/claims"
        \.id
        "inbound/items"
        \.actionId
        HTTP.Body.json(MedusaContracts1.Admin.Claims.Inbound.Items.Request.Update.self)
    }
}

extension MedusaContracts1.Admin.Claims.Inbound.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/claims"
        \.id
        "inbound/items"
        \.actionId
        HTTP.Query.form(MedusaContracts1.Admin.Claims.Inbound.Items.Request.DeleteQuery.self)
    }
}

extension MedusaContracts1.Admin.Claims.Inbound.Items {
    public enum Request {}
}

extension MedusaContracts1.Admin.Claims.Inbound.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [MedusaContracts1.Admin.Claims.Inbound.Items.Request.Create.Items]?

        public init(items: [MedusaContracts1.Admin.Claims.Inbound.Items.Request.Create.Items]? = nil) {
            self.items = items
        }
    }
}

extension MedusaContracts1.Admin.Claims.Inbound.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var quantity: Double?
        public var internalNote: String?
        public var reasonId: String?
        public var metadata: JSON?

        public init(quantity: Double? = nil, internalNote: String? = nil, reasonId: String? = nil, metadata: JSON? = nil) {
            self.quantity = quantity
            self.internalNote = internalNote
            self.reasonId = reasonId
            self.metadata = metadata
        }
    }
}

extension MedusaContracts1.Admin.Claims.Inbound.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.Claims.Inbound.Items.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var quantity: Double
        public var description: String?
        public var internalNote: String?
        public var reasonId: String?
        public var metadata: JSON?

        public init(id: String, quantity: Double, description: String? = nil, internalNote: String? = nil, reasonId: String? = nil, metadata: JSON? = nil) {
            self.id = id
            self.quantity = quantity
            self.description = description
            self.internalNote = internalNote
            self.reasonId = reasonId
            self.metadata = metadata
        }
    }
}
