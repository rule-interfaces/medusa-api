public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTaxRateRule: Hashable, Sendable, JSON.Coded {
        public var reference: String
        public var referenceId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(reference: String, referenceId: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.reference = reference
            self.referenceId = referenceId
            self.createdAt = createdAt
        }
    }
}
