public import JSON
import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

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
        fields: String? = nil,
        rate: Double? = nil,
        code: String? = nil,
        rules: [Medusa.AdminCreateTaxRateRule]? = nil,
        name: String? = nil,
        isDefault: Bool? = nil,
        isCombinable: Bool? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminTaxRateResponse {
        try await self.contract.admin.taxRates.update(
            id: self.id,
            MedusaContracts5.Admin.TaxRates.Request.UpdateQuery(fields: fields),
            MedusaContracts5.Admin.TaxRates.Request.Update(rate: rate, code: code, rules: rules, name: name, isDefault: isDefault, isCombinable: isCombinable, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminTaxRateDeleteResponse { try await self.contract.admin.taxRates.delete(id: self.id) }
}
