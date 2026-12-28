public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin.TaxRate {
    public struct Rules: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.TaxRate {
    public var rules: Medusa.Path.Admin.TaxRate.Rules { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.TaxRate.Rules {
    public func create(
        _ query: MedusaContracts5.Admin.TaxRates.Rules.Request.CreateQuery,
        _ request: MedusaContracts5.Admin.TaxRates.Rules.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminTaxRateResponse {
        try await self.contract.admin.taxRates.rules.create(id: self.id, query, request)
    }
}
