public import Coder
public import Email
public import JSON
import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct DraftOrder: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func draftOrder(_ id: String) -> Medusa.Path.Admin.DraftOrder { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.DraftOrder {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderResponse {
        try await self.contract.admin.draftOrders.get(id: self.id, MedusaContracts2.Admin.DraftOrders.Request.GetQuery(fields: fields))
    }

    public func update(
        fields: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        shippingAddress: Medusa.OrderAddress? = nil,
        billingAddress: Medusa.OrderAddress? = nil,
        metadata: JSON? = nil,
        customerId: String? = nil,
        salesChannelId: String? = nil,
        locale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderResponse {
        try await self.contract.admin.draftOrders.update(
            id: self.id,
            MedusaContracts2.Admin.DraftOrders.Request.UpdateQuery(fields: fields),
            MedusaContracts2.Admin.DraftOrders.Request.Update(
                email: email,
                shippingAddress: shippingAddress,
                billingAddress: billingAddress,
                metadata: metadata,
                customerId: customerId,
                salesChannelId: salesChannelId,
                locale: locale
            )
        )
    }

    public func delete() async throws(Medusa.Failure) { try await self.contract.admin.draftOrders.delete(id: self.id) }

    public func convertToOrder(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.draftOrders.convertToOrder(id: self.id, MedusaContracts2.Admin.DraftOrders.Request.ConvertToOrder(fields: fields))
    }
}
