public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Store: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func store(_ id: String) -> Medusa.Path.Admin.Store { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Store {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminStoreResponse {
        try await self.contract.admin.stores.get(id: self.id, MedusaContracts5.Admin.Stores.Request.GetQuery(fields: fields))
    }

    public func update(_ query: MedusaContracts5.Admin.Stores.Request.UpdateQuery, _ request: MedusaContracts5.Admin.Stores.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminStoreResponse {
        try await self.contract.admin.stores.update(id: self.id, query, request)
    }
}
