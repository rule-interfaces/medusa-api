public import JSON
public import Medusa_Contracts_5
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct TaxRates: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var taxRates: Medusa.Path.Admin.TaxRates { .init(contract: contract) }
}

extension Medusa.Path.Admin.TaxRates {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        taxRegionId: MedusaContracts5.Admin.TaxRates.Request.ListQuery.TaxRegionId? = nil,
        isDefault: MedusaContracts5.Admin.TaxRates.Request.ListQuery.IsDefault? = nil,
        createdAt: MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.TaxRates.Reply.List {
        try await self.contract.admin.taxRates.list(
            MedusaContracts5.Admin.TaxRates.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                taxRegionId: taxRegionId,
                isDefault: isDefault,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        name: String,
        taxRegionId: String,
        code: String,
        fields: String? = nil,
        rate: Double? = nil,
        rules: [Medusa.AdminCreateTaxRateRule]? = nil,
        isDefault: Bool? = nil,
        isCombinable: Bool? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminTaxRateResponse {
        try await self.contract.admin.taxRates.create(
            MedusaContracts5.Admin.TaxRates.Request.CreateQuery(fields: fields),
            MedusaContracts5.Admin.TaxRates.Request.Create(
                name: name,
                taxRegionId: taxRegionId,
                code: code,
                rate: rate,
                rules: rules,
                isDefault: isDefault,
                isCombinable: isCombinable,
                metadata: metadata
            )
        )
    }
}
