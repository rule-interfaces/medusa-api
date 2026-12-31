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

extension MedusaContracts4.Admin.ShippingOptions.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Request.CreateQuery,
                _ request: MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Request.Create
            ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Reply.Create
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Rules.Batch: HTTP.Interface {}

extension MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/shipping-options"
        \.id
        "rules/batch"
        HTTP.Query.form(MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Rules.Batch {
    public enum Request {}
}

extension MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var create: [Medusa.AdminCreateShippingOptionRule]?
        public var update: [Medusa.AdminUpdateShippingOptionRule]?
        public var delete: [String]?

        public init(create: [Medusa.AdminCreateShippingOptionRule]? = nil, update: [Medusa.AdminUpdateShippingOptionRule]? = nil, delete: [String]? = nil) {
            self.create = create
            self.update = update
            self.delete = delete
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Rules.Batch {
    public enum Reply {}
}

extension MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var created: [Medusa.AdminShippingOptionRule]
        public var updated: [Medusa.AdminShippingOptionRule]
        public var deleted: MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Reply.Create.Deleted

        public init(created: [Medusa.AdminShippingOptionRule], updated: [Medusa.AdminShippingOptionRule], deleted: MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Reply.Create.Deleted) {
            self.created = created
            self.updated = updated
            self.deleted = deleted
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deleted: Hashable, Sendable, JSON.Coded {
        public var ids: [String]
        public var object: String
        public var deleted: Bool

        public init(ids: [String], object: String, deleted: Bool) {
            self.ids = ids
            self.object = object
            self.deleted = deleted
        }
    }
}
