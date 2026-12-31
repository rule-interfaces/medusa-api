public import Medusa_Contracts_3
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct PricePreferences: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var pricePreferences: Medusa.Path.Admin.PricePreferences { .init(contract: contract) }
}

extension Medusa.Path.Admin.PricePreferences {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Id? = nil,
        attribute: MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Attribute? = nil,
        value: MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Value? = nil,
        q: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminPricePreferenceListResponse {
        try await self.contract.admin.pricePreferences.list(
            MedusaContracts3.Admin.PricePreferences.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                id: id,
                attribute: attribute,
                value: value,
                q: q,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(attribute: String, value: String, fields: String? = nil, isTaxInclusive: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminPricePreferenceResponse {
        try await self.contract.admin.pricePreferences.create(
            MedusaContracts3.Admin.PricePreferences.Request.CreateQuery(fields: fields),
            MedusaContracts3.Admin.PricePreferences.Request.Create(attribute: attribute, value: value, isTaxInclusive: isTaxInclusive)
        )
    }
}
