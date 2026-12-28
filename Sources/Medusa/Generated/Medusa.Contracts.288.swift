public import Coder
public import IETF_RFC_3339
public import JSON
public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct SearchIndex: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func searchIndex(_ id: String) -> Medusa.Path.Admin.SearchIndex { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.SearchIndex {
    public func delete() async throws(Medusa.Failure) -> Medusa.AdminSearchIndexDeleteResponse { try await self.contract.admin.searchIndexes.delete(id: self.id) }

    public func reindex(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filters: JSON? = nil,
        strategy: MedusaContracts5.Admin.SearchIndexes.Request.Reindex.Strategy? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminSearchIndexReindexResponse {
        try await self.contract.admin.searchIndexes.reindex(id: self.id, MedusaContracts5.Admin.SearchIndexes.Request.Reindex(since: since, filters: filters, strategy: strategy))
    }
}
