public import JSON
public import Medusa_Contracts_4
public import Medusa_Types_2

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
        fields: String? = nil,
        name: String? = nil,
        currencyCode: String? = nil,
        countries: [String]? = nil,
        automaticTaxes: Bool? = nil,
        paymentProviders: [String]? = nil,
        metadata: JSON? = nil,
        isTaxInclusive: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminRegionResponse {
        try await self.contract.admin.regions.update(
            id: self.id,
            MedusaContracts4.Admin.Regions.Request.UpdateQuery(fields: fields),
            MedusaContracts4.Admin.Regions.Request.Update(
                name: name,
                currencyCode: currencyCode,
                countries: countries,
                automaticTaxes: automaticTaxes,
                paymentProviders: paymentProviders,
                metadata: metadata,
                isTaxInclusive: isTaxInclusive
            )
        )
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts4.Admin.Regions.Reply.Delete { try await self.contract.admin.regions.delete(id: self.id) }
}
