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
    public struct ShippingMethod: ShippingMethod.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.CreateQuery,
                _ request: MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse
            func update(
                id: String,
                actionId: String,
                _ query: MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.UpdateQuery,
                _ request: MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse
            func delete(
                id: String,
                actionId: String,
                _ query: MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.DeleteQuery
            ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod: HTTP.Interface {}

extension MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/exchanges"
        \.id
        "outbound/shipping-method"
        HTTP.Query.form(MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/exchanges"
        \.id
        "outbound/shipping-method"
        \.actionId
        HTTP.Query.form(MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/exchanges"
        \.id
        "outbound/shipping-method"
        \.actionId
        HTTP.Query.form(MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.DeleteQuery.self)
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod {
    public enum Request {}
}

extension MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shippingOptionId: String
        public var customAmount: Double?
        public var description: String?
        public var internalNote: String?
        public var metadata: JSON?

        public init(shippingOptionId: String, customAmount: Double? = nil, description: String? = nil, internalNote: String? = nil, metadata: JSON? = nil) {
            self.shippingOptionId = shippingOptionId
            self.customAmount = customAmount
            self.description = description
            self.internalNote = internalNote
            self.metadata = metadata
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var customAmount: Double?
        public var internalNote: String?
        public var metadata: JSON?

        public init(customAmount: Double? = nil, internalNote: String? = nil, metadata: JSON? = nil) {
            self.customAmount = customAmount
            self.internalNote = internalNote
            self.metadata = metadata
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
