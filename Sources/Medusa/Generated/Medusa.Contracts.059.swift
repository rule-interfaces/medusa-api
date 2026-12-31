public import Coder
public import Email
public import JSON
public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct DraftOrders: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var draftOrders: Medusa.Path.Admin.DraftOrders { .init(contract: contract) }
}

extension Medusa.Path.Admin.DraftOrders {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.Id? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        salesChannelId: [String]? = nil,
        regionId: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.RegionId? = nil,
        q: String? = nil,
        createdAt: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt? = nil,
        customerId: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CustomerId? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderListResponse {
        try await self.contract.admin.draftOrders.list(
            MedusaContracts2.Admin.DraftOrders.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                id: id,
                and: and,
                or: or,
                salesChannelId: salesChannelId,
                regionId: regionId,
                q: q,
                createdAt: createdAt,
                updatedAt: updatedAt,
                customerId: customerId,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        salesChannelId: String,
        email: Coder::Coder.Text<Email::Email.Address>,
        customerId: String,
        regionId: String,
        currencyCode: String,
        shippingMethods: [MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods],
        metadata: JSON,
        fields: String? = nil,
        status: String? = nil,
        billingAddress: MedusaContracts2.Admin.DraftOrders.Request.Create.BillingAddress? = nil,
        shippingAddress: MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingAddress? = nil,
        items: [MedusaContracts2.Admin.DraftOrders.Request.Create.Items]? = nil,
        promoCodes: [String]? = nil,
        noNotificationOrder: Bool? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderResponse {
        try await self.contract.admin.draftOrders.create(
            MedusaContracts2.Admin.DraftOrders.Request.CreateQuery(fields: fields),
            MedusaContracts2.Admin.DraftOrders.Request.Create(
                salesChannelId: salesChannelId,
                email: email,
                customerId: customerId,
                regionId: regionId,
                currencyCode: currencyCode,
                shippingMethods: shippingMethods,
                metadata: metadata,
                status: status,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                items: items,
                promoCodes: promoCodes,
                noNotificationOrder: noNotificationOrder,
                additionalData: additionalData
            )
        )
    }
}
