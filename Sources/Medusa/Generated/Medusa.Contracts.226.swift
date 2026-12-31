import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Order.PaymentSessions {
    public struct Authorize: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order.PaymentSessions {
    public var authorize: Medusa.Path.Admin.Order.PaymentSessions.Authorize { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.PaymentSessions.Authorize {
    public func create(paymentSessionId: String) async throws(Medusa.Failure) -> Medusa.AdminAuthorizeOrderPaymentSessionResponse {
        try await self.contract.admin.orders.paymentSessions.authorize.create(id: self.id, MedusaContracts3.Admin.Orders.PaymentSessions.Authorize.Request.Create(paymentSessionId: paymentSessionId))
    }
}
