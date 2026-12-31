public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTransaction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var accountId: String
        public var type: Medusa.AdminTransaction.TypeValue
        public var amount: Double
        public var account: Medusa.AdminStoreCreditAccount
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var note: String?
        public var reference: String?
        public var referenceId: String?

        public init(
            id: String,
            accountId: String,
            type: Medusa.AdminTransaction.TypeValue,
            amount: Double,
            account: Medusa.AdminStoreCreditAccount,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            note: String? = nil,
            reference: String? = nil,
            referenceId: String? = nil
        ) {
            self.id = id
            self.accountId = accountId
            self.type = type
            self.amount = amount
            self.account = account
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.note = note
            self.reference = reference
            self.referenceId = referenceId
        }
    }
}

extension Medusa.AdminTransaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}
