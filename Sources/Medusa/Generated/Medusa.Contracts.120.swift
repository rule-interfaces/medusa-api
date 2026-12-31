public import JSON
public import Medusa_Contracts_4
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Regions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var regions: Medusa.Path.Admin.Regions { .init(contract: contract) }
}

extension Medusa.Path.Admin.Regions {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts4.Admin.Regions.Request.ListQuery.Id? = nil,
        name: MedusaContracts4.Admin.Regions.Request.ListQuery.Name? = nil,
        createdAt: MedusaContracts4.Admin.Regions.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts4.Admin.Regions.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts4.Admin.Regions.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        currencyCode: MedusaContracts4.Admin.Regions.Request.ListQuery.CurrencyCode? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Regions.Reply.List {
        try await self.contract.admin.regions.list(
            MedusaContracts4.Admin.Regions.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                name: name,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                currencyCode: currencyCode,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        name: String,
        currencyCode: String,
        fields: String? = nil,
        countries: [String]? = nil,
        automaticTaxes: Bool? = nil,
        isTaxInclusive: Bool? = nil,
        paymentProviders: [String]? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminRegionResponse {
        try await self.contract.admin.regions.create(
            MedusaContracts4.Admin.Regions.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.Regions.Request.Create(
                name: name,
                currencyCode: currencyCode,
                countries: countries,
                automaticTaxes: automaticTaxes,
                isTaxInclusive: isTaxInclusive,
                paymentProviders: paymentProviders,
                metadata: metadata
            )
        )
    }
}
