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

extension MedusaContracts.API.Store.StoreCreditAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Claim: Claim.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StoreClaimStoreCreditAccountResponse
        }
    }
}

extension MedusaContracts.API.Store.StoreCreditAccounts.Claim: HTTP.Interface {}

extension MedusaContracts.API.Store.StoreCreditAccounts.Claim.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/store-credit-accounts/claim"
        HTTP.Query.form(MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.StoreCreditAccounts.Claim {
    public enum Request {}
}

extension MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}

extension MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
