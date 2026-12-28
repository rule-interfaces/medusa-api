public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreStoreCreditAccount: Hashable, Sendable, JSON.Coded {
        public var customer: Medusa.StoreCustomer
        public var id: String
        public var currencyCode: String
        public var credits: Double
        public var debits: Double
        public var balance: Double
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var customerId: String?
        public var code: String?

        public init(
            customer: Medusa.StoreCustomer,
            id: String,
            currencyCode: String,
            credits: Double,
            debits: Double,
            balance: Double,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customerId: String? = nil,
            code: String? = nil
        ) {
            self.customer = customer
            self.id = id
            self.currencyCode = currencyCode
            self.credits = credits
            self.debits = debits
            self.balance = balance
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.customerId = customerId
            self.code = code
        }
    }
}
