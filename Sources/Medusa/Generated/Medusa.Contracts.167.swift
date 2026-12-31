public import JSON
public import Medusa_Contracts_1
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

    public func update(fields: String? = nil, name: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminCustomerGroupResponse {
        try await self.contract.admin.customerGroups.update(
            id: self.id,
            MedusaContracts1.Admin.CustomerGroups.Request.UpdateQuery(fields: fields),
            MedusaContracts1.Admin.CustomerGroups.Request.Update(name: name, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts1.Admin.CustomerGroups.Reply.Delete { try await self.contract.admin.customerGroups.delete(id: self.id) }

    public func customers(fields: String? = nil, add: [String]? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminCustomerGroupResponse {
        try await self.contract.admin.customerGroups.customers(
            id: self.id,
            MedusaContracts1.Admin.CustomerGroups.Request.CustomersQuery(fields: fields),
            MedusaContracts1.Admin.CustomerGroups.Request.Customers(add: add, remove: remove)
        )
    }
}
