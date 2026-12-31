public import JSON
import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct PaymentCollection: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func paymentCollection(_ id: String) -> Medusa.Path.Admin.PaymentCollection { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.PaymentCollection {
    public func delete() async throws(Medusa.Failure) -> Medusa.AdminDeletePaymentCollectionResponse { try await self.contract.admin.paymentCollections.delete(id: self.id) }

    public func markAsPaid(orderId: String, fields: String? = nil, providerId: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminPaymentCollectionResponse {
        try await self.contract.admin.paymentCollections.markAsPaid(
            id: self.id,
            MedusaContracts3.Admin.PaymentCollections.Request.MarkAsPaidQuery(fields: fields),
            MedusaContracts3.Admin.PaymentCollections.Request.MarkAsPaid(orderId: orderId, providerId: providerId)
        )
    }

    public func paymentSessions(providerId: String, fields: String? = nil, data: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminPaymentCollectionResponse {
        try await self.contract.admin.paymentCollections.paymentSessions(
            id: self.id,
            MedusaContracts3.Admin.PaymentCollections.Request.PaymentSessionsQuery(fields: fields),
            MedusaContracts3.Admin.PaymentCollections.Request.PaymentSessions(providerId: providerId, data: data)
        )
    }
}
