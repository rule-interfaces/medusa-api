public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct PaymentCollections: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var paymentCollections: Medusa.Path.Admin.PaymentCollections { .init(contract: contract) }
}

extension Medusa.Path.Admin.PaymentCollections {
    public func create(
        _ query: MedusaContracts3.Admin.PaymentCollections.Request.CreateQuery,
        _ request: MedusaContracts3.Admin.PaymentCollections.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminPaymentCollectionResponse {
        try await self.contract.admin.paymentCollections.create(query, request)
    }
}
