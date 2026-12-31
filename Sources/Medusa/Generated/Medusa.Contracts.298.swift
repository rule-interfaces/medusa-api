import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_2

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
    public func create(reference: String, referenceId: String, fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminTaxRateResponse {
        try await self.contract.admin.taxRates.rules.create(
            id: self.id,
            MedusaContracts5.Admin.TaxRates.Rules.Request.CreateQuery(fields: fields),
            MedusaContracts5.Admin.TaxRates.Rules.Request.Create(reference: reference, referenceId: referenceId)
        )
    }
}
