public import Coder
public import IETF_RFC_3339
public import JSON
import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Fulfillments: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var fulfillments: Medusa.Path.Admin.Fulfillments { .init(contract: contract) }
}

extension Medusa.Path.Admin.Fulfillments {
    public func create(
        locationId: String,
        providerId: String,
        deliveryAddress: Medusa.AdminFulfillmentDeliveryAddress,
        items: [Medusa.AdminCreateFulfillmentItem],
        labels: [Medusa.AdminCreateFulfillmentLabel],
        orderId: String,
        fields: String? = nil,
        shippingOptionId: String? = nil,
        data: JSON? = nil,
        packedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shippedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentResponse {
        try await self.contract.admin.fulfillments.create(
            MedusaContracts2.Admin.Fulfillments.Request.CreateQuery(fields: fields),
            MedusaContracts2.Admin.Fulfillments.Request.Create(
                locationId: locationId,
                providerId: providerId,
                deliveryAddress: deliveryAddress,
                items: items,
                labels: labels,
                orderId: orderId,
                shippingOptionId: shippingOptionId,
                data: data,
                packedAt: packedAt,
                shippedAt: shippedAt,
                deliveredAt: deliveredAt,
                canceledAt: canceledAt,
                metadata: metadata
            )
        )
    }
}
