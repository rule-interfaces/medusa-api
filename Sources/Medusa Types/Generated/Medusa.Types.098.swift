public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreProductOption: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var isExclusive: Bool
        public var product: JSON?
        public var values: [Medusa.StoreProductOptionValue]?
        public var metadata: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var products: [Medusa.BaseProduct]?

        public init(
            id: String,
            title: String,
            isExclusive: Bool,
            product: JSON? = nil,
            values: [Medusa.StoreProductOptionValue]? = nil,
            metadata: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            products: [Medusa.BaseProduct]? = nil
        ) {
            self.id = id
            self.title = title
            self.isExclusive = isExclusive
            self.product = product
            self.values = values
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.products = products
        }
    }
}
