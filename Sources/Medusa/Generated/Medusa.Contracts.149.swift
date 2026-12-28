public import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct ApiKey: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func apiKey(_ id: String) -> Medusa.Path.Admin.ApiKey { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ApiKey {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminApiKeyResponse {
        try await self.contract.admin.apiKeys.get(id: self.id, MedusaContracts1.Admin.ApiKeys.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts1.Admin.ApiKeys.Request.UpdateQuery,
        _ request: MedusaContracts1.Admin.ApiKeys.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminApiKeyResponse {
        try await self.contract.admin.apiKeys.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts1.Admin.ApiKeys.Reply.Delete { try await self.contract.admin.apiKeys.delete(id: self.id) }

    public func revoke(
        _ query: MedusaContracts1.Admin.ApiKeys.Request.RevokeQuery,
        _ request: MedusaContracts1.Admin.ApiKeys.Request.Revoke
    ) async throws(Medusa.Failure) -> Medusa.AdminApiKeyResponse {
        try await self.contract.admin.apiKeys.revoke(id: self.id, query, request)
    }

    public func salesChannels(
        _ query: MedusaContracts1.Admin.ApiKeys.Request.SalesChannelsQuery,
        _ request: MedusaContracts1.Admin.ApiKeys.Request.SalesChannels
    ) async throws(Medusa.Failure) -> Medusa.AdminApiKeyResponse {
        try await self.contract.admin.apiKeys.salesChannels(id: self.id, query, request)
    }
}
