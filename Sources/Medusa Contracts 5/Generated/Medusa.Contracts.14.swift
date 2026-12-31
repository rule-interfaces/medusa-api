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
public import Medusa_Types_1

extension MedusaContracts5.Admin.Translations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statistics: Statistics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminTranslationStatisticsResponse
        }
    }
}

extension MedusaContracts5.Admin.Translations.Statistics: HTTP.Interface {}

extension MedusaContracts5.Admin.Translations.Statistics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/translations/statistics"
        HTTP.Query.form(MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.Translations.Statistics {
    public enum Request {}
}

extension MedusaContracts5.Admin.Translations.Statistics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var locales: MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.Locales
        public var entityTypes: MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.EntityTypes

        public init(locales: MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.Locales, entityTypes: MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.EntityTypes) {
            self.locales = locales
            self.entityTypes = entityTypes
        }
    }
}

extension MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.Locales {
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

extension MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.EntityTypes {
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

extension MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery {
    public indirect enum Locales: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery {
    public indirect enum EntityTypes: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
