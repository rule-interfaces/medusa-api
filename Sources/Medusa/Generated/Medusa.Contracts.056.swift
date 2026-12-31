public import JSON
public import Medusa_Contracts_1
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct CustomerGroups: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var customerGroups: Medusa.Path.Admin.CustomerGroups { .init(contract: contract) }
}

extension Medusa.Path.Admin.CustomerGroups {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.Id? = nil,
        name: MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.Name? = nil,
        customers: MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.Customers? = nil,
        createdBy: MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.CreatedBy? = nil,
        createdAt: MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts1.Admin.CustomerGroups.Reply.List {
        try await self.contract.admin.customerGroups.list(
            MedusaContracts1.Admin.CustomerGroups.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                name: name,
                customers: customers,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(name: String, fields: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminCustomerGroupResponse {
        try await self.contract.admin.customerGroups.create(
            MedusaContracts1.Admin.CustomerGroups.Request.CreateQuery(fields: fields),
            MedusaContracts1.Admin.CustomerGroups.Request.Create(name: name, metadata: metadata)
        )
    }
}
