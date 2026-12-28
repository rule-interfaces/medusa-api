public import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_1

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
        _ query: MedusaContracts1.Admin.Customers.Addresses.Request.UpdateQuery,
        _ request: MedusaContracts1.Admin.Customers.Addresses.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse {
        try await self.contract.admin.customers.addresses.update(id: self.id, addressId: self.addressId, query, request)
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> MedusaContracts1.Admin.Customers.Addresses.Reply.Delete {
        try await self.contract.admin.customers.addresses.delete(id: self.id, addressId: self.addressId, MedusaContracts1.Admin.Customers.Addresses.Request.DeleteQuery(fields: fields))
    }
}
