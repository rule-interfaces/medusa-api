import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts.API.Store.PaymentCollections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentSessions: PaymentSessions.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StorePaymentCollectionResponse
            func update(
                id: String,
                sessionId: String,
                _ query: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateQuery,
                _ headers: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateHeaders,
                _ request: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.StorePaymentCollectionResponse
        }
    }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions: HTTP.Interface {}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/payment-collections"
        \.id
        "payment-sessions"
        HTTP.Query.form(MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/payment-collections"
        \.id
        "payment-sessions"
        \.sessionId
        HTTP.Query.form(MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.Update.self)
    }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions {
    public enum Request {}
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var locale: String?

        public init(fields: String? = nil, locale: String? = nil) {
            self.fields = fields
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var providerId: String
        public var data: JSON?

        public init(providerId: String, data: JSON? = nil) {
            self.providerId = providerId
            self.data = data
        }
    }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?
        public var fields: String?

        public init(locale: String? = nil, fields: String? = nil) {
            self.locale = locale
            self.fields = fields
        }
    }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var clientData: JSON

        public init(clientData: JSON) {
            self.clientData = clientData
        }
    }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
