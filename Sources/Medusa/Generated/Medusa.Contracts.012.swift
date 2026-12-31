public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts.API.Auth.Verification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Request: Request.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts.API.Auth.Verification.Request.Request.Create) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts.API.Auth.Verification.Request: HTTP.Interface {}

extension MedusaContracts.API.Auth.Verification.Request.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/verification/request"
        HTTP.Body.json(MedusaContracts.API.Auth.Verification.Request.Request.Create.self)
    }
}

extension MedusaContracts.API.Auth.Verification.Request {
    public enum Request {}
}

extension MedusaContracts.API.Auth.Verification.Request.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var entityType: String
        public var codeProvider: String
        public var metadata: JSON?

        public init(entityId: String, entityType: String, codeProvider: String, metadata: JSON? = nil) {
            self.entityId = entityId
            self.entityType = entityType
            self.codeProvider = codeProvider
            self.metadata = metadata
        }
    }
}
