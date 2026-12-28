public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Search: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var search: Medusa.Path.Admin.Search { .init(contract: contract) }
}

extension Medusa.Path.Admin.Search {
    public func get(q: String? = nil, entity: [String]? = nil, limit: Double? = nil, offset: Double? = nil) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Search.Reply.Get {
        try await self.contract.admin.search.get(MedusaContracts5.Admin.Search.Request.GetQuery(q: q, entity: entity, limit: limit, offset: offset))
    }
}
