public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTaxRate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var rate: Double
        public var code: String
        public var name: String
        public var metadata: JSON
        public var taxRegionId: String
        public var isCombinable: Bool
        public var isDefault: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var taxRegion: Medusa.AdminTaxRegion
        public var rules: [Medusa.AdminTaxRateRule]

        public init(
            id: String,
            rate: Double,
            code: String,
            name: String,
            metadata: JSON,
            taxRegionId: String,
            isCombinable: Bool,
            isDefault: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            taxRegion: Medusa.AdminTaxRegion,
            rules: [Medusa.AdminTaxRateRule]
        ) {
            self.id = id
            self.rate = rate
            self.code = code
            self.name = name
            self.metadata = metadata
            self.taxRegionId = taxRegionId
            self.isCombinable = isCombinable
            self.isDefault = isDefault
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.createdBy = createdBy
            self.taxRegion = taxRegion
            self.rules = rules
        }
    }
}
