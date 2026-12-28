public import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct CustomerGroup: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func customerGroup(_ id: String) -> Medusa.Path.Admin.CustomerGroup { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.CustomerGroup {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminCustomerGroupResponse {
        try await self.contract.admin.customerGroups.get(id: self.id, MedusaContracts1.Admin.CustomerGroups.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts1.Admin.CustomerGroups.Request.UpdateQuery,
        _ request: MedusaContracts1.Admin.CustomerGroups.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminCustomerGroupResponse {
        try await self.contract.admin.customerGroups.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts1.Admin.CustomerGroups.Reply.Delete { try await self.contract.admin.customerGroups.delete(id: self.id) }

    public func customers(
        _ query: MedusaContracts1.Admin.CustomerGroups.Request.CustomersQuery,
        _ request: MedusaContracts1.Admin.CustomerGroups.Request.Customers
    ) async throws(Medusa.Failure) -> Medusa.AdminCustomerGroupResponse {
        try await self.contract.admin.customerGroups.customers(id: self.id, query, request)
    }
}
