public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct TaxRate: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func taxRate(_ id: String) -> Medusa.Path.Admin.TaxRate { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.TaxRate {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminTaxRateResponse {
        try await self.contract.admin.taxRates.get(id: self.id, MedusaContracts5.Admin.TaxRates.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts5.Admin.TaxRates.Request.UpdateQuery,
        _ request: MedusaContracts5.Admin.TaxRates.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminTaxRateResponse {
        try await self.contract.admin.taxRates.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminTaxRateDeleteResponse { try await self.contract.admin.taxRates.delete(id: self.id) }
}
