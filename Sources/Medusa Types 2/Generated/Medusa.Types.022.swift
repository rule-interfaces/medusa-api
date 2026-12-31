public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminInvite: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var accepted: Bool
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: String?
        public var metadata: JSON?
        public var rbacRoles: [Medusa.AdminRbacRole]?

        public init(
            id: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            accepted: Bool,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            token: String? = nil,
            metadata: JSON? = nil,
            rbacRoles: [Medusa.AdminRbacRole]? = nil
        ) {
            self.id = id
            self.email = email
            self.accepted = accepted
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.token = token
            self.metadata = metadata
            self.rbacRoles = rbacRoles
        }
    }
}
