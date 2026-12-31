import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct PaymentCollections: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var paymentCollections: Medusa.Path.Admin.PaymentCollections { .init(contract: contract) }
}

extension Medusa.Path.Admin.PaymentCollections {
    public func create(orderId: String, amount: Double, fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminPaymentCollectionResponse {
        try await self.contract.admin.paymentCollections.create(
            MedusaContracts3.Admin.PaymentCollections.Request.CreateQuery(fields: fields),
            MedusaContracts3.Admin.PaymentCollections.Request.Create(orderId: orderId, amount: amount)
        )
    }
}
