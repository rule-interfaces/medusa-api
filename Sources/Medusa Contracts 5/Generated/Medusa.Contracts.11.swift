public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts5.Admin.Translations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts5.Admin.Translations.Entities.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminTranslationEntitiesResponse
        }
    }
}

extension MedusaContracts5.Admin.Translations.Entities: HTTP.Interface {}

extension MedusaContracts5.Admin.Translations.Entities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/translations/entities"
        HTTP.Query.form(MedusaContracts5.Admin.Translations.Entities.Request.ListQuery.self)
    }
}

extension MedusaContracts5.Admin.Translations.Entities {
    public enum Request {}
}

extension MedusaContracts5.Admin.Translations.Entities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: String
        public var id: MedusaContracts5.Admin.Translations.Entities.Request.ListQuery.Id?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var fields: String?

        public init(
            type: String,
            id: MedusaContracts5.Admin.Translations.Entities.Request.ListQuery.Id? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            fields: String? = nil
        ) {
            self.type = type
            self.id = id
            self.limit = limit
            self.offset = offset
            self.order = order
            self.withDeleted = withDeleted
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.Translations.Entities.Request.ListQuery.Id {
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

extension MedusaContracts5.Admin.Translations.Entities.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
