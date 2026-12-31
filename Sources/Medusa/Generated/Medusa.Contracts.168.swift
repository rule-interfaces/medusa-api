public import Coder
public import Email
public import JSON
public import Medusa_Contracts_1
public import Medusa_Types_2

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
        email: Coder::Coder.Text<Email::Email.Address>,
        companyName: String,
        firstName: String,
        lastName: String,
        phone: String,
        metadata: JSON,
        fields: String? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse {
        try await self.contract.admin.customers.update(
            id: self.id,
            MedusaContracts1.Admin.Customers.Request.UpdateQuery(fields: fields),
            MedusaContracts1.Admin.Customers.Request.Update(
                email: email,
                companyName: companyName,
                firstName: firstName,
                lastName: lastName,
                phone: phone,
                metadata: metadata,
                additionalData: additionalData
            )
        )
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts1.Admin.Customers.Reply.Delete { try await self.contract.admin.customers.delete(id: self.id) }

    public func customerGroups(fields: String? = nil, add: [String]? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse {
        try await self.contract.admin.customers.customerGroups(
            id: self.id,
            MedusaContracts1.Admin.Customers.Request.CustomerGroupsQuery(fields: fields),
            MedusaContracts1.Admin.Customers.Request.CustomerGroups(add: add, remove: remove)
        )
    }
}
