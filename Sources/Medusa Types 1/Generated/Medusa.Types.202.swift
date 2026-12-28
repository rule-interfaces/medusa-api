public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthMfaChallenge: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var methods: [String]
        public var authIdentityId: String?
        public var authProvider: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var attempts: Int64?
        public var maxAttempts: Int64?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?

        public init(
            id: String,
            methods: [String],
            authIdentityId: String? = nil,
            authProvider: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attempts: Int64? = nil,
            maxAttempts: Int64? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.methods = methods
            self.authIdentityId = authIdentityId
            self.authProvider = authProvider
            self.expiresAt = expiresAt
            self.attempts = attempts
            self.maxAttempts = maxAttempts
            self.completedAt = completedAt
            self.metadata = metadata
        }
    }
}
