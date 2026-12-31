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
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts.API.Store {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReturnReasons: ReturnReasons.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: MedusaContracts.API.Store.ReturnReasons.Request.ListQuery,
                _ headers: MedusaContracts.API.Store.ReturnReasons.Request.ListHeaders
            ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.ReturnReasons.Reply.List
            func get(
                id: String,
                _ query: MedusaContracts.API.Store.ReturnReasons.Request.GetQuery,
                _ headers: MedusaContracts.API.Store.ReturnReasons.Request.GetHeaders
            ) async throws(Medusa.Failure) -> Medusa.StoreReturnReasonResponse
        }
    }
}

extension MedusaContracts.API.Store.ReturnReasons: HTTP.Interface {}

extension MedusaContracts.API.Store.ReturnReasons.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/return-reasons"
        HTTP.Query.form(MedusaContracts.API.Store.ReturnReasons.Request.ListQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.ReturnReasons.Request.ListHeaders.self)
    }
}

extension MedusaContracts.API.Store.ReturnReasons.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/return-reasons"
        \.id
        HTTP.Query.form(MedusaContracts.API.Store.ReturnReasons.Request.GetQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.ReturnReasons.Request.GetHeaders.self)
    }
}

extension MedusaContracts.API.Store.ReturnReasons {
    public enum Request {}
}

extension MedusaContracts.API.Store.ReturnReasons.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var locale: String?

        public init(fields: String? = nil, offset: Double? = nil, limit: Double? = nil, order: String? = nil, withDeleted: Bool? = nil, locale: String? = nil) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.withDeleted = withDeleted
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.ReturnReasons.Request {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.ReturnReasons.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var locale: String?

        public init(fields: String? = nil, locale: String? = nil) {
            self.fields = fields
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.ReturnReasons.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.ReturnReasons {
    public enum Reply {}
}

extension MedusaContracts.API.Store.ReturnReasons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var returnReasons: [Medusa.StoreReturnReason]

        public init(limit: Double, offset: Double, count: Double, returnReasons: [Medusa.StoreReturnReason]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.returnReasons = returnReasons
        }
    }
}

extension MedusaContracts.API.Store.ReturnReasons.Request.ListHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.ReturnReasons.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.ReturnReasons.Request.GetHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.ReturnReasons.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
