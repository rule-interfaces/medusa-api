public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminAuditLogResponse: Hashable, Sendable, JSON.Coded {
        public var auditLog: Medusa.AdminAuditLog

        public init(auditLog: Medusa.AdminAuditLog) {
            self.auditLog = auditLog
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminClaimPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var orderPreview: Medusa.AdminOrderPreview
        public var claim: Medusa.Indirect<Medusa.AdminClaim>

        @inline(never)
        public init(orderPreview: Medusa.AdminOrderPreview, claim: Medusa.Indirect<Medusa.AdminClaim>) {
            self.orderPreview = orderPreview
            self.claim = claim
        }
    }
}
