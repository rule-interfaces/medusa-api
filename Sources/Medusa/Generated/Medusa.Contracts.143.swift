public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Uploads: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var uploads: Medusa.Path.Admin.Uploads { .init(contract: contract) }
}

extension Medusa.Path.Admin.Uploads {
    public func create(_ request: MedusaContracts5.Admin.Uploads.Request.CreateBody) async throws(Medusa.Failure) -> Medusa.AdminFileListResponse {
        try await self.contract.admin.uploads.create(request)
    }
}
