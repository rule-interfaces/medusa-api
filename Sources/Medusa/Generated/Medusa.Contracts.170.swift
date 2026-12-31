public import JSON
public import Medusa_Contracts_1
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Customer {
    public struct Address: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let addressId: String
    }
}

extension Medusa.Path.Admin.Customer {
    public func address(_ addressId: String) -> Medusa.Path.Admin.Customer.Address { .init(contract: contract, id: id, addressId: addressId) }
}

extension Medusa.Path.Admin.Customer.Address {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminCustomerAddressResponse {
        try await self.contract.admin.customers.addresses.get(id: self.id, addressId: self.addressId, MedusaContracts1.Admin.Customers.Addresses.Request.GetQuery(fields: fields))
    }

    public func update(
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
        try await self.contract.admin.customers.addresses.update(
            id: self.id,
            addressId: self.addressId,
            MedusaContracts1.Admin.Customers.Addresses.Request.UpdateQuery(fields: fields),
            MedusaContracts1.Admin.Customers.Addresses.Request.Update(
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

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> MedusaContracts1.Admin.Customers.Addresses.Reply.Delete {
        try await self.contract.admin.customers.addresses.delete(id: self.id, addressId: self.addressId, MedusaContracts1.Admin.Customers.Addresses.Request.DeleteQuery(fields: fields))
    }
}
