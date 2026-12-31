import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Exchange {
    public struct Request: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Exchange {
    public var request: Medusa.Path.Admin.Exchange.Request { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Exchange.Request {
    public func create(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangeRequestResponse {
        try await self.contract.admin.exchanges.request.create(id: self.id, MedusaContracts2.Admin.Exchanges.Request.Request.CreateQuery(fields: fields))
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminExchangeDeleteResponse { try await self.contract.admin.exchanges.request.delete(id: self.id) }
}
