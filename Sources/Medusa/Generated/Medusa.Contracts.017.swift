public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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
    public struct Carts: Carts.Interface, Sendable {
        public protocol Interface {
            var giftCards: MedusaContracts.API.Store.Carts.GiftCards { get }
            var lineItems: MedusaContracts.API.Store.Carts.LineItems { get }
            var promotions: MedusaContracts.API.Store.Carts.Promotions { get }
            func create(
                _ query: MedusaContracts.API.Store.Carts.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.Carts.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.Carts.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
            func get(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.Request.GetQuery,
                _ headers: MedusaContracts.API.Store.Carts.Request.GetHeaders
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
            func update(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.Request.UpdateQuery,
                _ headers: MedusaContracts.API.Store.Carts.Request.UpdateHeaders,
                _ request: MedusaContracts.API.Store.Carts.Request.Update
            ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.Reply.Update
            func complete(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.Request.CompleteQuery,
                _ headers: MedusaContracts.API.Store.Carts.Request.CompleteHeaders
            ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.Reply.Complete
            func customer(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.Request.CustomerQuery,
                _ headers: MedusaContracts.API.Store.Carts.Request.CustomerHeaders,
                _ request: MedusaContracts.API.Store.Carts.Request.Customer
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
            func shippingMethods(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.Request.ShippingMethodsQuery,
                _ headers: MedusaContracts.API.Store.Carts.Request.ShippingMethodsHeaders,
                _ request: MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
            func storeCredits(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.Request.StoreCreditsQuery,
                _ headers: MedusaContracts.API.Store.Carts.Request.StoreCreditsHeaders,
                _ request: MedusaContracts.API.Store.Carts.Request.StoreCredits
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
            func taxes(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.Request.TaxesQuery,
                _ headers: MedusaContracts.API.Store.Carts.Request.TaxesHeaders
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
        }
    }
}

extension MedusaContracts.API.Store.Carts: HTTP.Interface {}

extension MedusaContracts.API.Store.Carts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.Carts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/carts"
        \.id
        HTTP.Query.form(MedusaContracts.API.Store.Carts.Request.GetQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.Request.GetHeaders.self)
    }
}

extension MedusaContracts.API.Store.Carts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        \.id
        HTTP.Query.form(MedusaContracts.API.Store.Carts.Request.UpdateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.Request.UpdateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.Request.Update.self)
    }
}

extension MedusaContracts.API.Store.Carts.Complete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        \.id
        "complete"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.Request.CompleteQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.Request.CompleteHeaders.self)
    }
}

extension MedusaContracts.API.Store.Carts.Customer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        \.id
        "customer"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.Request.CustomerQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.Request.CustomerHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.Request.Customer.self)
    }
}

extension MedusaContracts.API.Store.Carts.ShippingMethods: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        \.id
        "shipping-methods"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.Request.ShippingMethodsQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.Request.ShippingMethodsHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody.self)
    }
}

extension MedusaContracts.API.Store.Carts.StoreCredits: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        \.id
        "store-credits"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.Request.StoreCreditsQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.Request.StoreCreditsHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.Request.StoreCredits.self)
    }
}

extension MedusaContracts.API.Store.Carts.Taxes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        \.id
        "taxes"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.Request.TaxesQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.Request.TaxesHeaders.self)
    }
}

extension MedusaContracts.API.Store.Carts {
    public enum Request {}
}

extension MedusaContracts.API.Store.Carts.Request {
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

extension MedusaContracts.API.Store.Carts.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var regionId: String?
        public var shippingAddress: Medusa.StoreCartAddress?
        public var billingAddress: Medusa.StoreCartAddress?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var currencyCode: String?
        public var items: [Medusa.StoreCartLineItem]?
        public var salesChannelId: String?
        public var metadata: JSON?
        public var additionalData: JSON?

        @inline(never)
        public init(
            regionId: String? = nil,
            shippingAddress: Medusa.StoreCartAddress? = nil,
            billingAddress: Medusa.StoreCartAddress? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            currencyCode: String? = nil,
            items: [Medusa.StoreCartLineItem]? = nil,
            salesChannelId: String? = nil,
            metadata: JSON? = nil,
            additionalData: JSON? = nil
        ) {
            self.regionId = regionId
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.email = email
            self.currencyCode = currencyCode
            self.items = items
            self.salesChannelId = salesChannelId
            self.metadata = metadata
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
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

extension MedusaContracts.API.Store.Carts.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var locale: String?

        public init(fields: String? = nil, locale: String? = nil) {
            self.fields = fields
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var regionId: String?
        public var customerId: String?
        public var salesChannelId: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var currencyCode: String?
        public var shippingAddressId: String?
        public var billingAddressId: String?
        public var billingAddress: MedusaContracts.API.Store.Carts.Request.Update.BillingAddress?
        public var shippingAddress: MedusaContracts.API.Store.Carts.Request.Update.ShippingAddress?
        public var metadata: JSON?
        public var additionalData: JSON?

        public init(
            regionId: String? = nil,
            customerId: String? = nil,
            salesChannelId: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            currencyCode: String? = nil,
            shippingAddressId: String? = nil,
            billingAddressId: String? = nil,
            billingAddress: MedusaContracts.API.Store.Carts.Request.Update.BillingAddress? = nil,
            shippingAddress: MedusaContracts.API.Store.Carts.Request.Update.ShippingAddress? = nil,
            metadata: JSON? = nil,
            additionalData: JSON? = nil
        ) {
            self.regionId = regionId
            self.customerId = customerId
            self.salesChannelId = salesChannelId
            self.email = email
            self.currencyCode = currencyCode
            self.shippingAddressId = shippingAddressId
            self.billingAddressId = billingAddressId
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.metadata = metadata
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CompleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var locale: String?

        public init(fields: String? = nil, locale: String? = nil) {
            self.fields = fields
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    public struct CompleteHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CustomerQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var locale: String?

        public init(fields: String? = nil, locale: String? = nil) {
            self.fields = fields
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    public struct CustomerHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var additionalData: JSON?

        public init(additionalData: JSON? = nil) {
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ShippingMethodsQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?
        public var fields: String?

        public init(locale: String? = nil, fields: String? = nil) {
            self.locale = locale
            self.fields = fields
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    public struct ShippingMethodsHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    public enum ShippingMethodsBody: Hashable, Sendable, JSON.Coded {
        indirect case storeAddCartShippingMethodsBase(MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody.StoreAddCartShippingMethodsBase)
        indirect case list([Medusa.StoreAddCartShippingMethodsBase])
        case other(JSON)
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StoreCreditsQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    public struct StoreCreditsHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCredits: Hashable, Sendable, JSON.Coded {
        public var amount: Double

        public init(amount: Double) {
            self.amount = amount
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TaxesQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?
        public var fields: String?

        public init(locale: String? = nil, fields: String? = nil) {
            self.locale = locale
            self.fields = fields
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request {
    public struct TaxesHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts {
    public enum Reply {}
}

extension MedusaContracts.API.Store.Carts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var cart: Medusa.StoreCart

        @inline(never)
        public init(cart: Medusa.StoreCart) {
            self.cart = cart
        }
    }
}

extension MedusaContracts.API.Store.Carts.Reply {
    public enum Complete: Hashable, Sendable, JSON.Coded {
        indirect case order(MedusaContracts.API.Store.Carts.Reply.Complete.Order)
        indirect case cart(MedusaContracts.API.Store.Carts.Reply.Complete.Cart)
        case other(JSON)
    }
}

extension MedusaContracts.API.Store.Carts.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request.GetHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request.UpdateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request.Update.BillingAddress {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["id"]) { return .updateAddress(try Medusa.UpdateAddress.coder.parse(json: json)) }
                if json.isObject { return .createAddress(try Medusa.CreateAddress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createAddress(let value): try Medusa.CreateAddress.coder.json(value)
                case .updateAddress(let value): try Medusa.UpdateAddress.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts.API.Store.Carts.Request.Update.ShippingAddress {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["id"]) { return .updateAddress(try Medusa.UpdateAddress.coder.parse(json: json)) }
                if json.isObject { return .createAddress(try Medusa.CreateAddress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createAddress(let value): try Medusa.CreateAddress.coder.json(value)
                case .updateAddress(let value): try Medusa.UpdateAddress.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts.API.Store.Carts.Request.Update {
    public enum BillingAddress: Hashable, Sendable, JSON.Coded {
        indirect case createAddress(Medusa.CreateAddress)
        indirect case updateAddress(Medusa.UpdateAddress)
        case other(JSON)
    }
}

extension MedusaContracts.API.Store.Carts.Request.Update {
    public enum ShippingAddress: Hashable, Sendable, JSON.Coded {
        indirect case createAddress(Medusa.CreateAddress)
        indirect case updateAddress(Medusa.UpdateAddress)
        case other(JSON)
    }
}

extension MedusaContracts.API.Store.Carts.Request.CompleteHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.Request.CompleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Reply.Complete.Cart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var name: String
        public var type: String

        public init(message: String, name: String, type: String) {
            self.message = message
            self.name = name
            self.type = type
        }
    }
}

extension MedusaContracts.API.Store.Carts.Reply.Complete {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["type", "cart", "error"]) { return .cart(try MedusaContracts.API.Store.Carts.Reply.Complete.Cart.coder.parse(json: json)) }
                if json.isObject && Medusa.has(json, ["type", "order"]) { return .order(try MedusaContracts.API.Store.Carts.Reply.Complete.Order.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .order(let value): try MedusaContracts.API.Store.Carts.Reply.Complete.Order.coder.json(value)
                case .cart(let value): try MedusaContracts.API.Store.Carts.Reply.Complete.Cart.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts.API.Store.Carts.Reply.Complete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var order: Medusa.StoreOrder

        @inline(never)
        public init(type: String, order: Medusa.StoreOrder) {
            self.type = type
            self.order = order
        }
    }
}

extension MedusaContracts.API.Store.Carts.Reply.Complete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cart: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var cart: Medusa.StoreCart
        public var error: MedusaContracts.API.Store.Carts.Reply.Complete.Cart.Error

        @inline(never)
        public init(type: String, cart: Medusa.StoreCart, error: MedusaContracts.API.Store.Carts.Reply.Complete.Cart.Error) {
            self.type = type
            self.cart = cart
            self.error = error
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request.CustomerHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.Request.CustomerHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request.ShippingMethodsHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.Request.ShippingMethodsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["option_id"]) {
                    return .storeAddCartShippingMethodsBase(try MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody.StoreAddCartShippingMethodsBase.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Medusa.StoreAddCartShippingMethodsBase.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .storeAddCartShippingMethodsBase(let value): try MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody.StoreAddCartShippingMethodsBase.coder.json(value)
                case .list(let value): try JSON.Array(Medusa.StoreAddCartShippingMethodsBase.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreAddCartShippingMethodsBase: Hashable, Sendable, JSON.Coded {
        public var optionId: String
        public var data: JSON?
        public var additionalData: JSON?

        public init(optionId: String, data: JSON? = nil, additionalData: JSON? = nil) {
            self.optionId = optionId
            self.data = data
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request.StoreCreditsHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.Request.StoreCreditsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Request.TaxesHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.Request.TaxesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
