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

extension MedusaContracts5.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Translations: Translations.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts5.Admin.Translations.Batch { get }
            var entities: MedusaContracts5.Admin.Translations.Entities { get }
            var settings: MedusaContracts5.Admin.Translations.Settings { get }
            var statistics: MedusaContracts5.Admin.Translations.Statistics { get }
            func list(_ query: MedusaContracts5.Admin.Translations.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Translations.Reply.List
        }
    }
}

extension MedusaContracts5.Admin.Translations: HTTP.Interface {}

extension MedusaContracts5.Admin.Translations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/translations"
        HTTP.Query.form(MedusaContracts5.Admin.Translations.Request.ListQuery.self)
    }
}

extension MedusaContracts5.Admin.Translations {
    public enum Request {}
}

extension MedusaContracts5.Admin.Translations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var referenceId: MedusaContracts5.Admin.Translations.Request.ListQuery.ReferenceId?
        public var reference: String?
        public var localeCode: MedusaContracts5.Admin.Translations.Request.ListQuery.LocaleCode?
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
            q: String? = nil,
            referenceId: MedusaContracts5.Admin.Translations.Request.ListQuery.ReferenceId? = nil,
            reference: String? = nil,
            localeCode: MedusaContracts5.Admin.Translations.Request.ListQuery.LocaleCode? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            fields: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil
        ) {
            self.q = q
            self.referenceId = referenceId
            self.reference = reference
            self.localeCode = localeCode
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

extension MedusaContracts5.Admin.Translations {
    public enum Reply {}
}

extension MedusaContracts5.Admin.Translations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var translations: [Medusa.AdminTranslation]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, translations: [Medusa.AdminTranslation], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.translations = translations
            self.estimateCount = estimateCount
        }
    }
}

extension MedusaContracts5.Admin.Translations.Request.ListQuery.ReferenceId {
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

extension MedusaContracts5.Admin.Translations.Request.ListQuery.LocaleCode {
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

extension MedusaContracts5.Admin.Translations.Request.ListQuery {
    public indirect enum ReferenceId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Translations.Request.ListQuery {
    public indirect enum LocaleCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
