public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseProductOption: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var isExclusive: Bool
        public var values: [Medusa.BaseProductOptionValue]?
        public var metadata: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var products: [JSON]?

        public init(
            id: String,
            title: String,
            isExclusive: Bool,
            values: [Medusa.BaseProductOptionValue]? = nil,
            metadata: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            products: [JSON]? = nil
        ) {
            self.id = id
            self.title = title
            self.isExclusive = isExclusive
            self.values = values
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.products = products
        }
    }
}
