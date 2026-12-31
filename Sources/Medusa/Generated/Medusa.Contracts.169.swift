public import JSON
public import Medusa_Contracts_1
public import Medusa_Types_2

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
        addressName: String,
        company: String,
        firstName: String,
        lastName: String,
        address1: String,
        address2: String,
        city: String,
        countryCode: String,
        province: String,
        postalCode: String,
        phone: String,
        metadata: JSON,
        fields: String? = nil,
        isDefaultShipping: Bool? = nil,
        isDefaultBilling: Bool? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse {
        try await self.contract.admin.customers.addresses.create(
            id: self.id,
            MedusaContracts1.Admin.Customers.Addresses.Request.CreateQuery(fields: fields),
            MedusaContracts1.Admin.Customers.Addresses.Request.Create(
                addressName: addressName,
                company: company,
                firstName: firstName,
                lastName: lastName,
                address1: address1,
                address2: address2,
                city: city,
                countryCode: countryCode,
                province: province,
                postalCode: postalCode,
                phone: phone,
                metadata: metadata,
                isDefaultShipping: isDefaultShipping,
                isDefaultBilling: isDefaultBilling,
                additionalData: additionalData
            )
        )
    }
}
