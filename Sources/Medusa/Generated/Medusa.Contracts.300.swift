public import JSON
import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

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

    public func update(fields: String? = nil, provinceCode: String? = nil, metadata: JSON? = nil, providerId: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminTaxRegionResponse {
        try await self.contract.admin.taxRegions.update(
            id: self.id,
            MedusaContracts5.Admin.TaxRegions.Request.UpdateQuery(fields: fields),
            MedusaContracts5.Admin.TaxRegions.Request.Update(provinceCode: provinceCode, metadata: metadata, providerId: providerId)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminTaxRegionDeleteResponse { try await self.contract.admin.taxRegions.delete(id: self.id) }
}
