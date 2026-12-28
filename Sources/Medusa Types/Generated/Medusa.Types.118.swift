public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCollection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var handle: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: JSON
        public var products: [Medusa.BaseProduct]?
        public var translations: [Medusa.AdminTranslation]?
        public var externalId: String?

        public init(
            id: String,
            title: String,
            handle: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: JSON,
            products: [Medusa.BaseProduct]? = nil,
            translations: [Medusa.AdminTranslation]? = nil,
            externalId: String? = nil
        ) {
            self.id = id
            self.title = title
            self.handle = handle
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.metadata = metadata
            self.products = products
            self.translations = translations
            self.externalId = externalId
        }
    }
}
