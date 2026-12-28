public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin.Order {
    public struct ShippingOptions: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order {
    public var shippingOptions: Medusa.Path.Admin.Order.ShippingOptions { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.ShippingOptions {
    public func get(isReturn: Bool? = nil, stockLocationId: String? = nil, shippingProfileId: String? = nil) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Orders.ShippingOptions.Reply.Get {
        try await self.contract.admin.orders.shippingOptions.get(
            id: self.id,
            MedusaContracts3.Admin.Orders.ShippingOptions.Request.GetQuery(isReturn: isReturn, stockLocationId: stockLocationId, shippingProfileId: shippingProfileId)
        )
    }
}
