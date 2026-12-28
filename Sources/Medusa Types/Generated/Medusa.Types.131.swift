public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPaymentCollection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var currencyCode: String
        public var amount: Double
        public var status: Medusa.AdminPaymentCollection.Status
        public var paymentProviders: [Medusa.AdminPaymentProvider]
        public var authorizedAmount: Double?
        public var capturedAmount: Double?
        public var refundedAmount: Double?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var paymentSessions: [Medusa.AdminPaymentSession]?
        public var payments: [Medusa.AdminPayment]?

        public init(
            id: String,
            currencyCode: String,
            amount: Double,
            status: Medusa.AdminPaymentCollection.Status,
            paymentProviders: [Medusa.AdminPaymentProvider],
            authorizedAmount: Double? = nil,
            capturedAmount: Double? = nil,
            refundedAmount: Double? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            paymentSessions: [Medusa.AdminPaymentSession]? = nil,
            payments: [Medusa.AdminPayment]? = nil
        ) {
            self.id = id
            self.currencyCode = currencyCode
            self.amount = amount
            self.status = status
            self.paymentProviders = paymentProviders
            self.authorizedAmount = authorizedAmount
            self.capturedAmount = capturedAmount
            self.refundedAmount = refundedAmount
            self.completedAt = completedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.paymentSessions = paymentSessions
            self.payments = payments
        }
    }
}

extension Medusa.AdminPaymentCollection.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "not_paid": .notPaid
            case "awaiting": .awaiting
            case "authorized": .authorized
            case "partially_authorized": .partiallyAuthorized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .notPaid: "not_paid"
        case .awaiting: "awaiting"
        case .authorized: "authorized"
        case .partiallyAuthorized: "partially_authorized"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminPaymentCollection {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case notPaid
        case awaiting
        case authorized
        case partiallyAuthorized
        case other(String)
    }
}
