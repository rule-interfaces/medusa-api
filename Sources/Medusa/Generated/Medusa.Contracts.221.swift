public import Coder
public import Email
public import JSON
import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Order: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func order(_ id: String) -> Medusa.Path.Admin.Order { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order {
    public func get(fields: String? = nil, version: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.get(id: self.id, MedusaContracts3.Admin.Orders.Request.GetQuery(fields: fields, version: version))
    }

    public func update(
        version: Double? = nil,
        fields: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        shippingAddress: Medusa.OrderAddress? = nil,
        billingAddress: Medusa.OrderAddress? = nil,
        metadata: JSON? = nil,
        locale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.update(
            id: self.id,
            MedusaContracts3.Admin.Orders.Request.UpdateQuery(version: version, fields: fields),
            MedusaContracts3.Admin.Orders.Request.Update(email: email, shippingAddress: shippingAddress, billingAddress: billingAddress, metadata: metadata, locale: locale)
        )
    }

    public func archive(fields: String? = nil, version: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.archive(id: self.id, MedusaContracts3.Admin.Orders.Request.ArchiveQuery(fields: fields, version: version))
    }

    public func cancel(fields: String? = nil, version: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.cancel(id: self.id, MedusaContracts3.Admin.Orders.Request.CancelQuery(fields: fields, version: version))
    }

    public func complete(fields: String? = nil, version: Double? = nil, additionalData: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.complete(
            id: self.id,
            MedusaContracts3.Admin.Orders.Request.CompleteQuery(fields: fields, version: version),
            MedusaContracts3.Admin.Orders.Request.Complete(additionalData: additionalData)
        )
    }

    public func creditLines(
        amount: Double,
        reference: String,
        referenceId: String,
        fields: String? = nil,
        version: Double? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.creditLines(
            id: self.id,
            MedusaContracts3.Admin.Orders.Request.CreditLinesQuery(fields: fields, version: version),
            MedusaContracts3.Admin.Orders.Request.CreditLines(amount: amount, reference: reference, referenceId: referenceId, metadata: metadata)
        )
    }
}
