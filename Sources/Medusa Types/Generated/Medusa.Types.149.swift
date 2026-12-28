public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreProductCategory: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var description: String
        public var handle: String
        public var rank: Double
        public var parentCategoryId: String
        public var parentCategory: JSON
        public var categoryChildren: [JSON]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: JSON?
        public var products: [Medusa.StoreProduct]?

        public init(
            id: String,
            name: String,
            description: String,
            handle: String,
            rank: Double,
            parentCategoryId: String,
            parentCategory: JSON,
            categoryChildren: [JSON],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: JSON? = nil,
            products: [Medusa.StoreProduct]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.handle = handle
            self.rank = rank
            self.parentCategoryId = parentCategoryId
            self.parentCategory = parentCategory
            self.categoryChildren = categoryChildren
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.metadata = metadata
            self.products = products
        }
    }
}
