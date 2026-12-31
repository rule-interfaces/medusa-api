import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct AuditLog: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func auditLog(_ id: String) -> Medusa.Path.Admin.AuditLog { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.AuditLog {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminAuditLogResponse {
        try await self.contract.admin.auditLogs.get(id: self.id, MedusaContracts1.Admin.AuditLogs.Request.GetQuery(fields: fields))
    }
}
