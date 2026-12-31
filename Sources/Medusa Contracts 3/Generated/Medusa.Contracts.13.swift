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

extension MedusaContracts3.Admin.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentProviders: PaymentProviders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts3.Admin.Payments.PaymentProviders.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Payments.PaymentProviders.Reply.List
        }
    }
}

extension MedusaContracts3.Admin.Payments.PaymentProviders: HTTP.Interface {}

extension MedusaContracts3.Admin.Payments.PaymentProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/payments/payment-providers"
        HTTP.Query.form(MedusaContracts3.Admin.Payments.PaymentProviders.Request.ListQuery.self)
    }
}

extension MedusaContracts3.Admin.Payments.PaymentProviders {
    public enum Request {}
}

extension MedusaContracts3.Admin.Payments.PaymentProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: MedusaContracts3.Admin.Payments.PaymentProviders.Request.ListQuery.Id
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var isEnabled: Bool?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?

        public init(
            id: MedusaContracts3.Admin.Payments.PaymentProviders.Request.ListQuery.Id,
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            isEnabled: Bool? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.id = id
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.isEnabled = isEnabled
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts3.Admin.Payments.PaymentProviders {
    public enum Reply {}
}

extension MedusaContracts3.Admin.Payments.PaymentProviders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var paymentProviders: [Medusa.AdminPaymentProvider]

        public init(limit: Double, offset: Double, count: Double, paymentProviders: [Medusa.AdminPaymentProvider]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.paymentProviders = paymentProviders
        }
    }
}

extension MedusaContracts3.Admin.Payments.PaymentProviders.Request.ListQuery.Id {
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

extension MedusaContracts3.Admin.Payments.PaymentProviders.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
