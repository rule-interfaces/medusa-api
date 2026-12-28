public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPaymentSession: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var amount: Double
        public var currencyCode: String
        public var providerId: String
        public var data: JSON
        public var status: Medusa.AdminPaymentSession.Status
        public var context: JSON?
        public var authorizedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var paymentCollection: JSON?
        public var payment: Medusa.BasePayment?

        public init(
            id: String,
            amount: Double,
            currencyCode: String,
            providerId: String,
            data: JSON,
            status: Medusa.AdminPaymentSession.Status,
            context: JSON? = nil,
            authorizedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            paymentCollection: JSON? = nil,
            payment: Medusa.BasePayment? = nil
        ) {
            self.id = id
            self.amount = amount
            self.currencyCode = currencyCode
            self.providerId = providerId
            self.data = data
            self.status = status
            self.context = context
            self.authorizedAt = authorizedAt
            self.paymentCollection = paymentCollection
            self.payment = payment
        }
    }
}

extension Medusa.AdminPaymentSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorized": .authorized
            case "captured": .captured
            case "canceled": .canceled
            case "pending": .pending
            case "requires_more": .requiresMore
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorized: "authorized"
        case .captured: "captured"
        case .canceled: "canceled"
        case .pending: "pending"
        case .requiresMore: "requires_more"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminPaymentSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorized
        case captured
        case canceled
        case pending
        case requiresMore
        case error
        case other(String)
    }
}
