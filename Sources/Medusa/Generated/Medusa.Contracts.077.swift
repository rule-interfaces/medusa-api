public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct FulfillmentSets: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var fulfillmentSets: Medusa.Path.Admin.FulfillmentSets { .init(contract: contract) }
}

extension Medusa.Path.Admin {
    public struct Fulfillments: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var fulfillments: Medusa.Path.Admin.Fulfillments { .init(contract: contract) }
}

extension Medusa.Path.Admin.Fulfillments {
    public func create(
        _ query: MedusaContracts2.Admin.Fulfillments.Request.CreateQuery,
        _ request: MedusaContracts2.Admin.Fulfillments.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentResponse {
        try await self.contract.admin.fulfillments.create(query, request)
    }
}
