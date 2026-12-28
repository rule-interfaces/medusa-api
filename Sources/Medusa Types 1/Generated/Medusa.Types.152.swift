public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminAuditLogRequest: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var route: String
        public var path: String
        public var statusCode: Double
        public var requestId: String
        public var ipAddress: String
        public var userAgent: String

        public init(method: String, route: String, path: String, statusCode: Double, requestId: String, ipAddress: String, userAgent: String) {
            self.method = method
            self.route = route
            self.path = path
            self.statusCode = statusCode
            self.requestId = requestId
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}
