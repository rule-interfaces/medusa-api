public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct TaxRegion: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func taxRegion(_ id: String) -> Medusa.Path.Admin.TaxRegion { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.TaxRegion {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminTaxRegionResponse {
        try await self.contract.admin.taxRegions.get(id: self.id, MedusaContracts5.Admin.TaxRegions.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts5.Admin.TaxRegions.Request.UpdateQuery,
        _ request: MedusaContracts5.Admin.TaxRegions.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminTaxRegionResponse {
        try await self.contract.admin.taxRegions.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminTaxRegionDeleteResponse { try await self.contract.admin.taxRegions.delete(id: self.id) }
}
