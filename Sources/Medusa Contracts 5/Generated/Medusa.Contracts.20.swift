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
public import Medusa_Types_2

extension MedusaContracts5.Admin.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: MedusaContracts5.Admin.Users.Roles.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminUserRoleListResponse
            func create(id: String, _ request: MedusaContracts5.Admin.Users.Roles.Request.Create) async throws(Medusa.Failure)
            func delete(id: String, _ request: MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRequest) async throws(Medusa.Failure)
            func delete(id: String, roleId: String, _ request: MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRoleId) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts5.Admin.Users.Roles: HTTP.Interface {}

extension MedusaContracts5.Admin.Users.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/users"
        \.id
        "roles"
        HTTP.Query.form(MedusaContracts5.Admin.Users.Roles.Request.ListQuery.self)
    }
}

extension MedusaContracts5.Admin.Users.Roles.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/users"
        \.id
        "roles"
        HTTP.Body.json(MedusaContracts5.Admin.Users.Roles.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.Users.Roles.DeleteIdRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/users"
        \.id
        "roles"
        HTTP.Body.json(MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRequest.self)
    }
}

extension MedusaContracts5.Admin.Users.Roles.DeleteIdRoleId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/users"
        \.id
        "roles"
        \.roleId
        HTTP.Body.json(MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRoleId.self)
    }
}

extension MedusaContracts5.Admin.Users.Roles {
    public enum Request {}
}

extension MedusaContracts5.Admin.Users.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var roleId: MedusaContracts5.Admin.Users.Roles.Request.ListQuery.RoleId?
        public var scope: MedusaContracts5.Admin.Users.Roles.Request.ListQuery.Scope?
        public var scopeId: MedusaContracts5.Admin.Users.Roles.Request.ListQuery.ScopeId?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var fields: String?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?

        public init(
            roleId: MedusaContracts5.Admin.Users.Roles.Request.ListQuery.RoleId? = nil,
            scope: MedusaContracts5.Admin.Users.Roles.Request.ListQuery.Scope? = nil,
            scopeId: MedusaContracts5.Admin.Users.Roles.Request.ListQuery.ScopeId? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            fields: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil
        ) {
            self.roleId = roleId
            self.scope = scope
            self.scopeId = scopeId
            self.limit = limit
            self.offset = offset
            self.order = order
            self.withDeleted = withDeleted
            self.fields = fields
            self.and = and
            self.or = or
        }
    }
}

extension MedusaContracts5.Admin.Users.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var assignments: [MedusaContracts5.Admin.Users.Roles.Request.Create.Assignments]?

        public init(assignments: [MedusaContracts5.Admin.Users.Roles.Request.Create.Assignments]? = nil) {
            self.assignments = assignments
        }
    }
}

extension MedusaContracts5.Admin.Users.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteIdRequest: Hashable, Sendable, JSON.Coded {
        public var assignments: [MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRequest.Assignments]?

        public init(assignments: [MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRequest.Assignments]? = nil) {
            self.assignments = assignments
        }
    }
}

extension MedusaContracts5.Admin.Users.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteIdRoleId: Hashable, Sendable, JSON.Coded {
        public var scope: String?
        public var scopeId: String?

        public init(scope: String? = nil, scopeId: String? = nil) {
            self.scope = scope
            self.scopeId = scopeId
        }
    }
}

extension MedusaContracts5.Admin.Users.Roles.Request.ListQuery.RoleId {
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

extension MedusaContracts5.Admin.Users.Roles.Request.ListQuery.Scope {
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

extension MedusaContracts5.Admin.Users.Roles.Request.ListQuery.ScopeId {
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

extension MedusaContracts5.Admin.Users.Roles.Request.ListQuery {
    public indirect enum RoleId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Users.Roles.Request.ListQuery {
    public indirect enum Scope: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Users.Roles.Request.ListQuery {
    public indirect enum ScopeId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Users.Roles.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assignments: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var scope: String?
        public var scopeId: String?

        public init(roleId: String, scope: String? = nil, scopeId: String? = nil) {
            self.roleId = roleId
            self.scope = scope
            self.scopeId = scopeId
        }
    }
}

extension MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assignments: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var scope: String?
        public var scopeId: String?

        public init(roleId: String, scope: String? = nil, scopeId: String? = nil) {
            self.roleId = roleId
            self.scope = scope
            self.scopeId = scopeId
        }
    }
}
