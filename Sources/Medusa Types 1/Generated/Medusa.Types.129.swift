public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTranslation: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var referenceId: String
        public var reference: String
        public var localeCode: String
        public var translations: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            referenceId: String,
            reference: String,
            localeCode: String,
            translations: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.referenceId = referenceId
            self.reference = reference
            self.localeCode = localeCode
            self.translations = translations
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}
