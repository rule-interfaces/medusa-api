public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Order {
    public struct Fulfillments: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order {
    public var fulfillments: Medusa.Path.Admin.Order.Fulfillments { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.Fulfillments {
    public func create(
        items: [MedusaContracts3.Admin.Orders.Fulfillments.Request.Create.Items],
        locationId: String,
        metadata: JSON,
        fields: String? = nil,
        version: Double? = nil,
        noNotification: Bool? = nil,
        deliveryAddress: Medusa.AdminFulfillmentDeliveryAddress? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.fulfillments.create(
            id: self.id,
            MedusaContracts3.Admin.Orders.Fulfillments.Request.CreateQuery(fields: fields, version: version),
            MedusaContracts3.Admin.Orders.Fulfillments.Request.Create(
                items: items,
                locationId: locationId,
                metadata: metadata,
                noNotification: noNotification,
                deliveryAddress: deliveryAddress,
                additionalData: additionalData
            )
        )
    }
}
