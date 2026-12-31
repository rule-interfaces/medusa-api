public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseCapture: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var amount: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var payment: JSON
        public var createdBy: String?

        public init(id: String, amount: Double, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, payment: JSON, createdBy: String? = nil) {
            self.id = id
            self.amount = amount
            self.createdAt = createdAt
            self.payment = payment
            self.createdBy = createdBy
        }
    }
}
