public import JSON
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store.Customers.Me {
    public struct Addresses: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store.Customers.Me {
    public var addresses: Medusa.Path.Store.Customers.Me.Addresses { .init(contract: contract) }
}

extension Medusa.Path.Store.Customers.Me.Addresses {
    public func list(
        city: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.City? = nil,
        postalCode: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.PostalCode? = nil,
        countryCode: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.CountryCode? = nil,
        q: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        locale: String? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerAddressListResponse {
        try await self.contract.store.customers.me.addresses.list(
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery(
                city: city,
                postalCode: postalCode,
                countryCode: countryCode,
                q: q,
                and: and,
                or: or,
                locale: locale,
                limit: limit,
                offset: offset,
                order: order,
                withDeleted: withDeleted,
                fields: fields
            ),
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }

    public func create(
        fields: String? = nil,
        locale: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        phone: String? = nil,
        company: String? = nil,
        address1: String? = nil,
        address2: String? = nil,
        city: String? = nil,
        countryCode: String? = nil,
        province: String? = nil,
        postalCode: String? = nil,
        addressName: String? = nil,
        isDefaultShipping: Bool? = nil,
        isDefaultBilling: Bool? = nil,
        metadata: JSON? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse {
        try await self.contract.store.customers.me.addresses.create(
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.Create(
                firstName: firstName,
                lastName: lastName,
                phone: phone,
                company: company,
                address1: address1,
                address2: address2,
                city: city,
                countryCode: countryCode,
                province: province,
                postalCode: postalCode,
                addressName: addressName,
                isDefaultShipping: isDefaultShipping,
                isDefaultBilling: isDefaultBilling,
                metadata: metadata
            )
        )
    }
}
