import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct SearchIndexes: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var searchIndexes: Medusa.Path.Admin.SearchIndexes { .init(contract: contract) }
}

extension Medusa.Path.Admin.SearchIndexes {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminSearchIndexListResponse { try await self.contract.admin.searchIndexes.get() }
}
