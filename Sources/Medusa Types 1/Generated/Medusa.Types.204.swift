public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthVerification: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var authIdentityId: String
        public var entityType: String
        public var codeProvider: String
        public var id: String?
        public var providerMetadata: JSON?
        public var metadata: JSON?
        public var verifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            entityId: String,
            authIdentityId: String,
            entityType: String,
            codeProvider: String,
            id: String? = nil,
            providerMetadata: JSON? = nil,
            metadata: JSON? = nil,
            verifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.entityId = entityId
            self.authIdentityId = authIdentityId
            self.entityType = entityType
            self.codeProvider = codeProvider
            self.id = id
            self.providerMetadata = providerMetadata
            self.metadata = metadata
            self.verifiedAt = verifiedAt
            self.requestedAt = requestedAt
        }
    }
}
