public import Medusa_Contracts_1
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct AuditLogs: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var auditLogs: Medusa.Path.Admin.AuditLogs { .init(contract: contract) }
}

extension Medusa.Path.Admin.AuditLogs {
    public func list(
        id: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Id? = nil,
        actorType: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ActorType? = nil,
        actorId: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ActorId? = nil,
        action: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Action? = nil,
        resourceType: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ResourceType? = nil,
        resourceId: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ResourceId? = nil,
        outcome: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome? = nil,
        q: String? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        startedAt: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.StartedAt? = nil,
        fields: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts1.Admin.AuditLogs.Reply.List {
        try await self.contract.admin.auditLogs.list(
            MedusaContracts1.Admin.AuditLogs.Request.ListQuery(
                id: id,
                actorType: actorType,
                actorId: actorId,
                action: action,
                resourceType: resourceType,
                resourceId: resourceId,
                outcome: outcome,
                q: q,
                limit: limit,
                offset: offset,
                order: order,
                startedAt: startedAt,
                fields: fields
            )
        )
    }
}
