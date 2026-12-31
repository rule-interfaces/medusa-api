public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPropertyLabel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var entity: String
        public var property: String
        public var label: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            id: String,
            entity: String,
            property: String,
            label: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.id = id
            self.entity = entity
            self.property = property
            self.label = label
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}
