public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTaxRegion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var countryCode: String
        public var provinceCode: String
        public var metadata: JSON
        public var parentId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var taxRates: [JSON]
        public var parent: JSON
        public var children: [JSON]

        public init(
            id: String,
            countryCode: String,
            provinceCode: String,
            metadata: JSON,
            parentId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            taxRates: [JSON],
            parent: JSON,
            children: [JSON]
        ) {
            self.id = id
            self.countryCode = countryCode
            self.provinceCode = provinceCode
            self.metadata = metadata
            self.parentId = parentId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.createdBy = createdBy
            self.taxRates = taxRates
            self.parent = parent
            self.children = children
        }
    }
}
