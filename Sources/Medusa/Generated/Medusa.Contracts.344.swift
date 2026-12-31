public import Coder
public import Email
public import JSON
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct Carts: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var carts: Medusa.Path.Store.Carts { .init(contract: contract) }
}

extension Medusa.Path.Store.Carts {
    public func create(
        fields: String? = nil,
        locale: String? = nil,
        regionId: String? = nil,
        shippingAddress: Medusa.StoreCartAddress? = nil,
        billingAddress: Medusa.StoreCartAddress? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        currencyCode: String? = nil,
        items: [Medusa.StoreCartLineItem]? = nil,
        salesChannelId: String? = nil,
        metadata: JSON? = nil,
        additionalData: JSON? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.create(
            MedusaContracts.API.Store.Carts.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Carts.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Carts.Request.Create(
                regionId: regionId,
                shippingAddress: shippingAddress,
                billingAddress: billingAddress,
                email: email,
                currencyCode: currencyCode,
                items: items,
                salesChannelId: salesChannelId,
                metadata: metadata,
                additionalData: additionalData
            )
        )
    }
}
