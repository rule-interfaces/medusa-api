public import JSON
public import Medusa_Contracts_4
public import Medusa_Types_2

extension Medusa.Path.Admin.Return {
    public struct Receive: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Return {
    public var receive: Medusa.Path.Admin.Return.Receive { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Return.Receive {
    public func create(fields: String? = nil, internalNote: String? = nil, description: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderReturnResponse {
        try await self.contract.admin.returns.receive.create(
            id: self.id,
            MedusaContracts4.Admin.Returns.Receive.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.Returns.Receive.Request.Create(internalNote: internalNote, description: description, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts4.Admin.Returns.Receive.Reply.Delete { try await self.contract.admin.returns.receive.delete(id: self.id) }
}
