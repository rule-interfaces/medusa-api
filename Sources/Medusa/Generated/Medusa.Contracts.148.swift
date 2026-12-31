public import Medusa_Contracts_1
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

    public func update(title: String, fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminApiKeyResponse {
        try await self.contract.admin.apiKeys.update(id: self.id, MedusaContracts1.Admin.ApiKeys.Request.UpdateQuery(fields: fields), MedusaContracts1.Admin.ApiKeys.Request.Update(title: title))
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts1.Admin.ApiKeys.Reply.Delete { try await self.contract.admin.apiKeys.delete(id: self.id) }

    public func revoke(fields: String? = nil, revokeIn: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminApiKeyResponse {
        try await self.contract.admin.apiKeys.revoke(id: self.id, MedusaContracts1.Admin.ApiKeys.Request.RevokeQuery(fields: fields), MedusaContracts1.Admin.ApiKeys.Request.Revoke(revokeIn: revokeIn))
    }

    public func salesChannels(fields: String? = nil, add: [String]? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminApiKeyResponse {
        try await self.contract.admin.apiKeys.salesChannels(
            id: self.id,
            MedusaContracts1.Admin.ApiKeys.Request.SalesChannelsQuery(fields: fields),
            MedusaContracts1.Admin.ApiKeys.Request.SalesChannels(add: add, remove: remove)
        )
    }
}
