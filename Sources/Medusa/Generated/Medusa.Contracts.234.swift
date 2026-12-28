public import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1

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

    public func markAsPaid(
        _ query: MedusaContracts3.Admin.PaymentCollections.Request.MarkAsPaidQuery,
        _ request: MedusaContracts3.Admin.PaymentCollections.Request.MarkAsPaid
    ) async throws(Medusa.Failure) -> Medusa.AdminPaymentCollectionResponse {
        try await self.contract.admin.paymentCollections.markAsPaid(id: self.id, query, request)
    }

    public func paymentSessions(
        _ query: MedusaContracts3.Admin.PaymentCollections.Request.PaymentSessionsQuery,
        _ request: MedusaContracts3.Admin.PaymentCollections.Request.PaymentSessions
    ) async throws(Medusa.Failure) -> Medusa.AdminPaymentCollectionResponse {
        try await self.contract.admin.paymentCollections.paymentSessions(id: self.id, query, request)
    }
}
