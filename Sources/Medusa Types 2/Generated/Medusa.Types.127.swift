public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminGiftCard: Hashable, Sendable, JSON.Coded {
        public var lineItem: Medusa.AdminOrderLineItem
        public var customer: Medusa.AdminCustomer
        public var id: String
        public var code: String
        public var status: Medusa.AdminGiftCard.Status
        public var value: Double
        public var currencyCode: String
        public var customerId: String
        public var referenceId: String
        public var note: String
        public var reference: String
        public var expiresAt: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        @inline(never)
        public init(
            lineItem: Medusa.AdminOrderLineItem,
            customer: Medusa.AdminCustomer,
            id: String,
            code: String,
            status: Medusa.AdminGiftCard.Status,
            value: Double,
            currencyCode: String,
            customerId: String,
            referenceId: String,
            note: String,
            reference: String,
            expiresAt: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.lineItem = lineItem
            self.customer = customer
            self.id = id
            self.code = code
            self.status = status
            self.value = value
            self.currencyCode = currencyCode
            self.customerId = customerId
            self.referenceId = referenceId
            self.note = note
            self.reference = reference
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Medusa.AdminGiftCard.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "redeemed": .redeemed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .redeemed: "redeemed"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminGiftCard {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case redeemed
        case other(String)
    }
}
