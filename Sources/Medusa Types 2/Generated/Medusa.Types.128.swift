public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminRbacRole: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var description: String
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var policies: [Medusa.AdminRbacPolicy]?
        public var scope: Medusa.AdminRbacRole.Scope?

        public init(
            id: String,
            name: String,
            description: String,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            policies: [Medusa.AdminRbacPolicy]? = nil,
            scope: Medusa.AdminRbacRole.Scope? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.policies = policies
            self.scope = scope
        }
    }
}

extension Medusa.AdminRbacRole {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String

        public init(type: String, id: String) {
            self.type = type
            self.id = id
        }
    }
}
