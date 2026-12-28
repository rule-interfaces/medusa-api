public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderShippingMethodTaxLine: Hashable, Sendable, JSON.Coded {
        public var shippingMethod: JSON
        public var shippingMethodId: String
        public var total: Double
        public var subtotal: Double
        public var id: String
        public var code: String
        public var rate: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var taxRateId: String?
        public var providerId: String?
        public var data: JSON?
        public var metadata: JSON?

        public init(
            shippingMethod: JSON,
            shippingMethodId: String,
            total: Double,
            subtotal: Double,
            id: String,
            code: String,
            rate: Double,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            taxRateId: String? = nil,
            providerId: String? = nil,
            data: JSON? = nil,
            metadata: JSON? = nil
        ) {
            self.shippingMethod = shippingMethod
            self.shippingMethodId = shippingMethodId
            self.total = total
            self.subtotal = subtotal
            self.id = id
            self.code = code
            self.rate = rate
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.taxRateId = taxRateId
            self.providerId = providerId
            self.data = data
            self.metadata = metadata
        }
    }
}
