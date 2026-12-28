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

extension MedusaContracts5.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Uploads: Uploads.Interface, Sendable {
        public protocol Interface {
            var presignedUrls: MedusaContracts5.Admin.Uploads.PresignedUrls { get }
            func create(_ request: MedusaContracts5.Admin.Uploads.Request.CreateBody) async throws(Medusa.Failure) -> Medusa.AdminFileListResponse
            func get(id: String, _ query: MedusaContracts5.Admin.Uploads.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminFileResponse
            func delete(id: String) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Uploads.Reply.Delete
        }
    }
}

extension MedusaContracts5.Admin.Uploads: HTTP.Interface {}

extension MedusaContracts5.Admin.Uploads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/uploads"
        HTTP.Body.json(MedusaContracts5.Admin.Uploads.Request.CreateBody.self)
    }
}

extension MedusaContracts5.Admin.Uploads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/uploads"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.Uploads.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.Uploads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/uploads"
        \.id
    }
}

extension MedusaContracts5.Admin.Uploads {
    public enum Request {}
}

extension MedusaContracts5.Admin.Uploads.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(MedusaContracts5.Admin.Uploads.Request.CreateBody.Object)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension MedusaContracts5.Admin.Uploads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.Uploads {
    public enum Reply {}
}

extension MedusaContracts5.Admin.Uploads.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.Files {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["name", "content"]) { return .name(try MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.Files.Name.coder.parse(json: json)) }
                if json.isObject { return .files(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .name(let value): try MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.Files.Name.coder.json(value)
                case .files(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.Files {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var content: String

        public init(name: String, content: String) {
            self.name = name
            self.content = content
        }
    }
}

extension MedusaContracts5.Admin.Uploads.Request.CreateBody.Object {
    public enum Files: Hashable, Sendable, JSON.Coded {
        indirect case name(MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.Files.Name)
        indirect case files(JSON)
        case other(JSON)
    }
}

extension MedusaContracts5.Admin.Uploads.Request.CreateBody {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["files"]) { return .object(try MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.Uploads.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var files: [MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.Files]

        public init(files: [MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.Files]) {
            self.files = files
        }
    }
}
