public import Coder
public import Email
public import JSON
public import Medusa_Contracts_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Customers: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var customers: Medusa.Path.Admin.Customers { .init(contract: contract) }
}

extension Medusa.Path.Admin.Customers {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        groups: MedusaContracts1.Admin.Customers.Request.ListQuery.Groups? = nil,
        q: String? = nil,
        id: MedusaContracts1.Admin.Customers.Request.ListQuery.Id? = nil,
        email: MedusaContracts1.Admin.Customers.Request.ListQuery.Email? = nil,
        companyName: MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName? = nil,
        firstName: MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName? = nil,
        lastName: MedusaContracts1.Admin.Customers.Request.ListQuery.LastName? = nil,
        createdBy: MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy? = nil,
        createdAt: MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Customers.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.Customers.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        hasAccount: Bool? = nil,
        withDeleted: Bool? = nil,
        phone: MedusaContracts1.Admin.Customers.Request.ListQuery.Phone? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts1.Admin.Customers.Reply.List {
        try await self.contract.admin.customers.list(
            MedusaContracts1.Admin.Customers.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                groups: groups,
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
                and: and,
                or: or,
                hasAccount: hasAccount,
                withDeleted: withDeleted,
                phone: phone
            )
        )
    }

    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        companyName: String,
        firstName: String,
        lastName: String,
        phone: String,
        metadata: JSON,
        fields: String? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse {
        try await self.contract.admin.customers.create(
            MedusaContracts1.Admin.Customers.Request.CreateQuery(fields: fields),
            MedusaContracts1.Admin.Customers.Request.Create(
                email: email,
                companyName: companyName,
                firstName: firstName,
                lastName: lastName,
                phone: phone,
                metadata: metadata,
                additionalData: additionalData
            )
        )
    }
}
