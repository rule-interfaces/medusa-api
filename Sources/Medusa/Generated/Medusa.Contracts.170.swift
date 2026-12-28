public import Medusa_Contracts_1
public import Medusa_Types

extension Medusa.Path.Admin.Customer {
    public struct Addresses: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Customer {
    public var addresses: Medusa.Path.Admin.Customer.Addresses { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Customer.Addresses {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        company: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.Company? = nil,
        city: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.City? = nil,
        countryCode: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.CountryCode? = nil,
        province: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.Province? = nil,
        postalCode: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.PostalCode? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts1.Admin.Customers.Addresses.Reply.List {
        try await self.contract.admin.customers.addresses.list(
            id: self.id,
            MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                company: company,
                city: city,
                countryCode: countryCode,
                province: province,
                postalCode: postalCode,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        _ query: MedusaContracts1.Admin.Customers.Addresses.Request.CreateQuery,
        _ request: MedusaContracts1.Admin.Customers.Addresses.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse {
        try await self.contract.admin.customers.addresses.create(id: self.id, query, request)
    }
}
