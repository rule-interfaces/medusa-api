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

extension MedusaContracts4.Admin.Promotions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RuleValueOptions: RuleValueOptions.Interface, Sendable {
        public protocol Interface {
            func list(
                ruleType: String,
                ruleAttributeId: String,
                _ query: MedusaContracts4.Admin.Promotions.RuleValueOptions.Request.ListQuery
            ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.RuleValueOptions.Reply.List
        }
    }
}

extension MedusaContracts4.Admin.Promotions.RuleValueOptions: HTTP.Interface {}

extension MedusaContracts4.Admin.Promotions.RuleValueOptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/promotions/rule-value-options"
        \.ruleType
        \.ruleAttributeId
        HTTP.Query.form(MedusaContracts4.Admin.Promotions.RuleValueOptions.Request.ListQuery.self)
    }
}

extension MedusaContracts4.Admin.Promotions.RuleValueOptions {
    public enum Request {}
}

extension MedusaContracts4.Admin.Promotions.RuleValueOptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var applicationMethodTargetType: String?
        public var q: String?
        public var value: MedusaContracts4.Admin.Promotions.RuleValueOptions.Request.ListQuery.Value?
        public var fields: String?

        public init(
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            applicationMethodTargetType: String? = nil,
            q: String? = nil,
            value: MedusaContracts4.Admin.Promotions.RuleValueOptions.Request.ListQuery.Value? = nil,
            fields: String? = nil
        ) {
            self.offset = offset
            self.limit = limit
            self.order = order
            self.withDeleted = withDeleted
            self.applicationMethodTargetType = applicationMethodTargetType
            self.q = q
            self.value = value
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.Promotions.RuleValueOptions {
    public enum Reply {}
}

extension MedusaContracts4.Admin.Promotions.RuleValueOptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var values: [Medusa.AdminRuleValueOption]

        public init(limit: Double, offset: Double, count: Double, values: [Medusa.AdminRuleValueOption]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.values = values
        }
    }
}

extension MedusaContracts4.Admin.Promotions.RuleValueOptions.Request.ListQuery.Value {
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

extension MedusaContracts4.Admin.Promotions.RuleValueOptions.Request.ListQuery {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
