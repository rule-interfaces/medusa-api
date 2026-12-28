public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Region: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func region(_ id: String) -> Medusa.Path.Admin.Region { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Region {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminRegionResponse {
        try await self.contract.admin.regions.get(id: self.id, MedusaContracts4.Admin.Regions.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts4.Admin.Regions.Request.UpdateQuery,
        _ request: MedusaContracts4.Admin.Regions.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminRegionResponse {
        try await self.contract.admin.regions.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts4.Admin.Regions.Reply.Delete { try await self.contract.admin.regions.delete(id: self.id) }
}
