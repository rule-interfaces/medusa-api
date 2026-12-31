public import JSON
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store.Customers.Me {
    public struct Address: Sendable {
        package let contract: MedusaContracts.API
        package let addressId: String
    }
}

extension Medusa.Path.Store.Customers.Me {
    public func address(_ addressId: String) -> Medusa.Path.Store.Customers.Me.Address { .init(contract: contract, addressId: addressId) }
}

extension Medusa.Path.Store.Customers.Me.Address {
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCustomerAddressResponse {
        try await self.contract.store.customers.me.addresses.get(
            addressId: self.addressId,
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }

    public func update(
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
        try await self.contract.store.customers.me.addresses.update(
            addressId: self.addressId,
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.Update(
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

    public func delete(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Customers.Me.Addresses.Reply.Delete {
        try await self.contract.store.customers.me.addresses.delete(
            addressId: self.addressId,
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
