public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts4.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PropertyLabels: PropertyLabels.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts4.Admin.PropertyLabels.Batch { get }
            func list(_ query: MedusaContracts4.Admin.PropertyLabels.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminPropertyLabelListResponse
            func create(_ request: MedusaContracts4.Admin.PropertyLabels.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminPropertyLabelResponse
            func get(id: String) async throws(Medusa.Failure) -> Medusa.AdminPropertyLabelResponse
            func update(id: String, _ request: MedusaContracts4.Admin.PropertyLabels.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminPropertyLabelResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminPropertyLabelDeleteResponse
        }
    }
}

extension MedusaContracts4.Admin.PropertyLabels: HTTP.Interface {}

extension MedusaContracts4.Admin.PropertyLabels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/property-labels"
        HTTP.Query.form(MedusaContracts4.Admin.PropertyLabels.Request.ListQuery.self)
    }
}

extension MedusaContracts4.Admin.PropertyLabels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/property-labels"
        HTTP.Body.json(MedusaContracts4.Admin.PropertyLabels.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.PropertyLabels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/property-labels"
        \.id
    }
}

extension MedusaContracts4.Admin.PropertyLabels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("admin/property-labels/batch")
        "admin/property-labels"
        \.id
        HTTP.Body.json(MedusaContracts4.Admin.PropertyLabels.Request.Update.self)
    }
}

extension MedusaContracts4.Admin.PropertyLabels.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/property-labels"
        \.id
    }
}

extension MedusaContracts4.Admin.PropertyLabels {
    public enum Request {}
}

extension MedusaContracts4.Admin.PropertyLabels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var entity: String?
        public var property: String?
        public var q: String?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var fields: String?

        public init(
            entity: String? = nil,
            property: String? = nil,
            q: String? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            fields: String? = nil
        ) {
            self.entity = entity
            self.property = property
            self.q = q
            self.limit = limit
            self.offset = offset
            self.order = order
            self.withDeleted = withDeleted
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.PropertyLabels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var entity: String
        public var property: String
        public var label: String
        public var description: String?

        public init(entity: String, property: String, label: String, description: String? = nil) {
            self.entity = entity
            self.property = property
            self.label = label
            self.description = description
        }
    }
}

extension MedusaContracts4.Admin.PropertyLabels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var description: String?

        public init(label: String? = nil, description: String? = nil) {
            self.label = label
            self.description = description
        }
    }
}
