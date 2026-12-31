import Coder_Macros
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
public import Medusa_Types_2

extension MedusaContracts4.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RefundReasons: RefundReasons.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts4.Admin.RefundReasons.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts4.Admin.RefundReasons.Reply.List
            func create(
                _ query: MedusaContracts4.Admin.RefundReasons.Request.CreateQuery,
                _ request: MedusaContracts4.Admin.RefundReasons.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.RefundReasonResponse
            func get(id: String, _ query: MedusaContracts4.Admin.RefundReasons.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.RefundReasonResponse
            func update(
                id: String,
                _ query: MedusaContracts4.Admin.RefundReasons.Request.UpdateQuery,
                _ request: MedusaContracts4.Admin.RefundReasons.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.RefundReasonResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminRefundReasonDeleteResponse
        }
    }
}

extension MedusaContracts4.Admin.RefundReasons: HTTP.Interface {}

extension MedusaContracts4.Admin.RefundReasons.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/refund-reasons"
        HTTP.Query.form(MedusaContracts4.Admin.RefundReasons.Request.ListQuery.self)
    }
}

extension MedusaContracts4.Admin.RefundReasons.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/refund-reasons"
        HTTP.Query.form(MedusaContracts4.Admin.RefundReasons.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.RefundReasons.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.RefundReasons.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/refund-reasons"
        \.id
        HTTP.Query.form(MedusaContracts4.Admin.RefundReasons.Request.GetQuery.self)
    }
}

extension MedusaContracts4.Admin.RefundReasons.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/refund-reasons"
        \.id
        HTTP.Query.form(MedusaContracts4.Admin.RefundReasons.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.RefundReasons.Request.Update.self)
    }
}

extension MedusaContracts4.Admin.RefundReasons.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/refund-reasons"
        \.id
    }
}

extension MedusaContracts4.Admin.RefundReasons {
    public enum Request {}
}

extension MedusaContracts4.Admin.RefundReasons.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var id: MedusaContracts4.Admin.RefundReasons.Request.ListQuery.Id?
        public var q: String?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            id: MedusaContracts4.Admin.RefundReasons.Request.ListQuery.Id? = nil,
            q: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.id = id
            self.q = q
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts4.Admin.RefundReasons.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.RefundReasons.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var code: String
        public var description: String?

        public init(label: String, code: String, description: String? = nil) {
            self.label = label
            self.code = code
            self.description = description
        }
    }
}

extension MedusaContracts4.Admin.RefundReasons.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.RefundReasons.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.RefundReasons.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var description: String?
        public var code: String?

        public init(label: String? = nil, description: String? = nil, code: String? = nil) {
            self.label = label
            self.description = description
            self.code = code
        }
    }
}

extension MedusaContracts4.Admin.RefundReasons {
    public enum Reply {}
}

extension MedusaContracts4.Admin.RefundReasons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var refundReasons: [Medusa.AdminRefundReason]

        public init(limit: Double, offset: Double, count: Double, refundReasons: [Medusa.AdminRefundReason]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.refundReasons = refundReasons
        }
    }
}

extension MedusaContracts4.Admin.RefundReasons.Request.ListQuery.Id {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.RefundReasons.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
