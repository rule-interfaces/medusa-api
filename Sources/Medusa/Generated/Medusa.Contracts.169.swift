public import Medusa_Contracts_1
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Customer: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func customer(_ id: String) -> Medusa.Path.Admin.Customer { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Customer {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse {
        try await self.contract.admin.customers.get(id: self.id, MedusaContracts1.Admin.Customers.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts1.Admin.Customers.Request.UpdateQuery,
        _ request: MedusaContracts1.Admin.Customers.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse {
        try await self.contract.admin.customers.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts1.Admin.Customers.Reply.Delete { try await self.contract.admin.customers.delete(id: self.id) }

    public func customerGroups(
        _ query: MedusaContracts1.Admin.Customers.Request.CustomerGroupsQuery,
        _ request: MedusaContracts1.Admin.Customers.Request.CustomerGroups
    ) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse {
        try await self.contract.admin.customers.customerGroups(id: self.id, query, request)
    }
}
