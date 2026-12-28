public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductType: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var value: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var translations: [Medusa.AdminTranslation]?
        public var externalId: String?

        public init(
            id: String,
            value: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            translations: [Medusa.AdminTranslation]? = nil,
            externalId: String? = nil
        ) {
            self.id = id
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.metadata = metadata
            self.translations = translations
            self.externalId = externalId
        }
    }
}
