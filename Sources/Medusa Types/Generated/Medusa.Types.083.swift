public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthResponse: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var mfaRequired: Bool?
        public var mfaChallenge: Medusa.AuthMfaChallenge?
        public var verificationRequired: Bool?
        public var verification: Medusa.AuthVerification?

        public init(token: String, mfaRequired: Bool? = nil, mfaChallenge: Medusa.AuthMfaChallenge? = nil, verificationRequired: Bool? = nil, verification: Medusa.AuthVerification? = nil) {
            self.token = token
            self.mfaRequired = mfaRequired
            self.mfaChallenge = mfaChallenge
            self.verificationRequired = verificationRequired
            self.verification = verification
        }
    }
}
