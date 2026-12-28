public import Medusa_Contracts_3
public import Medusa_Types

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

    public func capture(
        _ query: MedusaContracts3.Admin.Payments.Request.CaptureQuery,
        _ request: MedusaContracts3.Admin.Payments.Request.Capture
    ) async throws(Medusa.Failure) -> Medusa.AdminPaymentResponse {
        try await self.contract.admin.payments.capture(id: self.id, query, request)
    }

    public func refund(
        _ query: MedusaContracts3.Admin.Payments.Request.RefundQuery,
        _ request: MedusaContracts3.Admin.Payments.Request.Refund
    ) async throws(Medusa.Failure) -> Medusa.AdminPaymentResponse {
        try await self.contract.admin.payments.refund(id: self.id, query, request)
    }
}
