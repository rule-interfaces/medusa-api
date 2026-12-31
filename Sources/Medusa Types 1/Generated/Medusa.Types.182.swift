public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductCategory: Hashable, Sendable, JSON.Coded {
        public var categoryChildren: [JSON]
        public var parentCategory: JSON
        public var name: String
        public var description: String
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var handle: String
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isActive: Bool
        public var isInternal: Bool
        public var rank: Double
        public var parentCategoryId: String
        public var products: [JSON]?
        public var metadata: JSON?

        public init(
            categoryChildren: [JSON],
            parentCategory: JSON,
            name: String,
            description: String,
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            handle: String,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isActive: Bool,
            isInternal: Bool,
            rank: Double,
            parentCategoryId: String,
            products: [JSON]? = nil,
            metadata: JSON? = nil
        ) {
            self.categoryChildren = categoryChildren
            self.parentCategory = parentCategory
            self.name = name
            self.description = description
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.handle = handle
            self.deletedAt = deletedAt
            self.isActive = isActive
            self.isInternal = isInternal
            self.rank = rank
            self.parentCategoryId = parentCategoryId
            self.products = products
            self.metadata = metadata
        }
    }
}
