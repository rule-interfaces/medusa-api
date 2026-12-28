public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminAuditLog: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var startedAt: String
        public var endedAt: String
        public var actorType: String
        public var actorId: String
        public var impersonatorId: String
        public var action: String
        public var resourceType: String
        public var resourceId: String
        public var outcome: Medusa.AdminAuditLog.Outcome
        public var request: Medusa.AdminAuditLogRequest
        public var requestData: JSON
        public var responseData: JSON
        public var metadata: JSON

        public init(
            id: String,
            startedAt: String,
            endedAt: String,
            actorType: String,
            actorId: String,
            impersonatorId: String,
            action: String,
            resourceType: String,
            resourceId: String,
            outcome: Medusa.AdminAuditLog.Outcome,
            request: Medusa.AdminAuditLogRequest,
            requestData: JSON,
            responseData: JSON,
            metadata: JSON
        ) {
            self.id = id
            self.startedAt = startedAt
            self.endedAt = endedAt
            self.actorType = actorType
            self.actorId = actorId
            self.impersonatorId = impersonatorId
            self.action = action
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.outcome = outcome
            self.request = request
            self.requestData = requestData
            self.responseData = responseData
            self.metadata = metadata
        }
    }
}

extension Medusa.AdminAuditLog.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "succeeded": .succeeded
            case "denied": .denied
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .succeeded: "succeeded"
        case .denied: "denied"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminAuditLog {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case succeeded
        case denied
        case failed
        case other(String)
    }
}
