import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct PricePreference: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func pricePreference(_ id: String) -> Medusa.Path.Admin.PricePreference { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.PricePreference {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminPricePreferenceResponse {
        try await self.contract.admin.pricePreferences.get(id: self.id, MedusaContracts3.Admin.PricePreferences.Request.GetQuery(fields: fields))
    }

    public func update(fields: String? = nil, attribute: String? = nil, value: String? = nil, isTaxInclusive: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminPricePreferenceResponse {
        try await self.contract.admin.pricePreferences.update(
            id: self.id,
            MedusaContracts3.Admin.PricePreferences.Request.UpdateQuery(fields: fields),
            MedusaContracts3.Admin.PricePreferences.Request.Update(attribute: attribute, value: value, isTaxInclusive: isTaxInclusive)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminPricePreferenceDeleteResponse { try await self.contract.admin.pricePreferences.delete(id: self.id) }
}
