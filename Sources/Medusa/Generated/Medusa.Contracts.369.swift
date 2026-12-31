public import Coder
public import Email
public import JSON
public import Medusa_Types

extension Medusa.Path.Store {
    public struct Cart: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func cart(_ id: String) -> Medusa.Path.Store.Cart { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Cart {
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.get(
            id: self.id,
            MedusaContracts.API.Store.Carts.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Carts.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }

    public func update(
        fields: String? = nil,
        locale: String? = nil,
        regionId: String? = nil,
        customerId: String? = nil,
        salesChannelId: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        currencyCode: String? = nil,
        shippingAddressId: String? = nil,
        billingAddressId: String? = nil,
        billingAddress: MedusaContracts.API.Store.Carts.Request.Update.BillingAddress? = nil,
        shippingAddress: MedusaContracts.API.Store.Carts.Request.Update.ShippingAddress? = nil,
        metadata: JSON? = nil,
        additionalData: JSON? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.Reply.Update {
        try await self.contract.store.carts.update(
            id: self.id,
            MedusaContracts.API.Store.Carts.Request.UpdateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Carts.Request.UpdateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Carts.Request.Update(
                regionId: regionId,
                customerId: customerId,
                salesChannelId: salesChannelId,
                email: email,
                currencyCode: currencyCode,
                shippingAddressId: shippingAddressId,
                billingAddressId: billingAddressId,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                metadata: metadata,
                additionalData: additionalData
            )
        )
    }

    public func complete(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.Reply.Complete {
        try await self.contract.store.carts.complete(
            id: self.id,
            MedusaContracts.API.Store.Carts.Request.CompleteQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Carts.Request.CompleteHeaders(xMedusaLocale: xMedusaLocale)
        )
    }

    public func customer(fields: String? = nil, locale: String? = nil, additionalData: JSON? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.customer(
            id: self.id,
            MedusaContracts.API.Store.Carts.Request.CustomerQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Carts.Request.CustomerHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Carts.Request.Customer(additionalData: additionalData)
        )
    }

    public func shippingMethods(
        _ query: MedusaContracts.API.Store.Carts.Request.ShippingMethodsQuery,
        _ headers: MedusaContracts.API.Store.Carts.Request.ShippingMethodsHeaders,
        _ request: MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.shippingMethods(id: self.id, query, headers, request)
    }

    public func storeCredits(amount: Double, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.storeCredits(
            id: self.id,
            MedusaContracts.API.Store.Carts.Request.StoreCreditsQuery(locale: locale),
            MedusaContracts.API.Store.Carts.Request.StoreCreditsHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Carts.Request.StoreCredits(amount: amount)
        )
    }

    public func taxes(locale: String? = nil, fields: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.taxes(
            id: self.id,
            MedusaContracts.API.Store.Carts.Request.TaxesQuery(locale: locale, fields: fields),
            MedusaContracts.API.Store.Carts.Request.TaxesHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
