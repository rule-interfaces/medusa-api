import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Payment: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func payment(_ id: String) -> Medusa.Path.Admin.Payment { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Payment {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminPaymentResponse {
        try await self.contract.admin.payments.get(id: self.id, MedusaContracts3.Admin.Payments.Request.GetQuery(fields: fields))
    }

    public func capture(fields: String? = nil, amount: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminPaymentResponse {
        try await self.contract.admin.payments.capture(
            id: self.id,
            MedusaContracts3.Admin.Payments.Request.CaptureQuery(fields: fields),
            MedusaContracts3.Admin.Payments.Request.Capture(amount: amount)
        )
    }

    public func refund(
        fields: String? = nil,
        amount: Double? = nil,
        refundReasonId: String? = nil,
        note: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminPaymentResponse {
        try await self.contract.admin.payments.refund(
            id: self.id,
            MedusaContracts3.Admin.Payments.Request.RefundQuery(fields: fields),
            MedusaContracts3.Admin.Payments.Request.Refund(amount: amount, refundReasonId: refundReasonId, note: note, idempotencyKey: idempotencyKey)
        )
    }
}
