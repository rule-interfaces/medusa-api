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

extension MedusaContracts3.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentCollections: PaymentCollections.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MedusaContracts3.Admin.PaymentCollections.Request.CreateQuery,
                _ request: MedusaContracts3.Admin.PaymentCollections.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminPaymentCollectionResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminDeletePaymentCollectionResponse
            func markAsPaid(
                id: String,
                _ query: MedusaContracts3.Admin.PaymentCollections.Request.MarkAsPaidQuery,
                _ request: MedusaContracts3.Admin.PaymentCollections.Request.MarkAsPaid
            ) async throws(Medusa.Failure) -> Medusa.AdminPaymentCollectionResponse
            func paymentSessions(
                id: String,
                _ query: MedusaContracts3.Admin.PaymentCollections.Request.PaymentSessionsQuery,
                _ request: MedusaContracts3.Admin.PaymentCollections.Request.PaymentSessions
            ) async throws(Medusa.Failure) -> Medusa.AdminPaymentCollectionResponse
        }
    }
}

extension MedusaContracts3.Admin.PaymentCollections: HTTP.Interface {}

extension MedusaContracts3.Admin.PaymentCollections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/payment-collections"
        HTTP.Query.form(MedusaContracts3.Admin.PaymentCollections.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.PaymentCollections.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.PaymentCollections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/payment-collections"
        \.id
    }
}

extension MedusaContracts3.Admin.PaymentCollections.MarkAsPaid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/payment-collections"
        \.id
        "mark-as-paid"
        HTTP.Query.form(MedusaContracts3.Admin.PaymentCollections.Request.MarkAsPaidQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.PaymentCollections.Request.MarkAsPaid.self)
    }
}

extension MedusaContracts3.Admin.PaymentCollections.PaymentSessions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/payment-collections"
        \.id
        "payment-sessions"
        HTTP.Query.form(MedusaContracts3.Admin.PaymentCollections.Request.PaymentSessionsQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.PaymentCollections.Request.PaymentSessions.self)
    }
}

extension MedusaContracts3.Admin.PaymentCollections {
    public enum Request {}
}

extension MedusaContracts3.Admin.PaymentCollections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.PaymentCollections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var amount: Double

        public init(orderId: String, amount: Double) {
            self.orderId = orderId
            self.amount = amount
        }
    }
}

extension MedusaContracts3.Admin.PaymentCollections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MarkAsPaidQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.PaymentCollections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkAsPaid: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var providerId: String?

        public init(orderId: String, providerId: String? = nil) {
            self.orderId = orderId
            self.providerId = providerId
        }
    }
}

extension MedusaContracts3.Admin.PaymentCollections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PaymentSessionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.PaymentCollections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSessions: Hashable, Sendable, JSON.Coded {
        public var providerId: String
        public var data: JSON?

        public init(providerId: String, data: JSON? = nil) {
            self.providerId = providerId
            self.data = data
        }
    }
}
