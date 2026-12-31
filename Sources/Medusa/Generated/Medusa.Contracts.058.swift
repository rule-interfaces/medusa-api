public import Medusa_Contracts_1
public import Medusa_Types_1

extension Medusa.Path.Admin.Customers {
    public struct Export: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Customers {
    public var export: Medusa.Path.Admin.Customers.Export { .init(contract: contract) }
}

extension Medusa.Path.Admin.Customers.Export {
    public func create(
        groups: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Groups? = nil,
        hasAccount: Bool? = nil,
        q: String? = nil,
        id: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id? = nil,
        email: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email? = nil,
        companyName: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName? = nil,
        firstName: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName? = nil,
        lastName: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName? = nil,
        createdBy: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy? = nil,
        createdAt: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        phone: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Phone? = nil,
        format: MedusaContracts1.Admin.Customers.Export.Request.Create.Format? = nil,
        batchSize: MedusaContracts1.Admin.Customers.Export.Request.Create.BatchSize? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminExportCustomerResponse {
        try await self.contract.admin.customers.export.create(
            MedusaContracts1.Admin.Customers.Export.Request.CreateQuery(
                groups: groups,
                hasAccount: hasAccount,
                q: q,
                id: id,
                email: email,
                companyName: companyName,
                firstName: firstName,
                lastName: lastName,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                limit: limit,
                offset: offset,
                order: order,
                withDeleted: withDeleted,
                fields: fields,
                and: and,
                or: or,
                phone: phone
            ),
            MedusaContracts1.Admin.Customers.Export.Request.Create(format: format, batchSize: batchSize)
        )
    }
}
