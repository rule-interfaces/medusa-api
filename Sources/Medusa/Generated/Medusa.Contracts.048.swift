public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Store: Store.Interface, Sendable {
        public protocol Interface {
            var carts: MedusaContracts.API.Store.Carts { get }
            var collections: MedusaContracts.API.Store.Collections { get }
            var currencies: MedusaContracts.API.Store.Currencies { get }
            var customers: MedusaContracts.API.Store.Customers { get }
            var giftCards: MedusaContracts.API.Store.GiftCards { get }
            var locales: MedusaContracts.API.Store.Locales { get }
            var orders: MedusaContracts.API.Store.Orders { get }
            var paymentCollections: MedusaContracts.API.Store.PaymentCollections { get }
            var paymentProviders: MedusaContracts.API.Store.PaymentProviders { get }
            var productCategories: MedusaContracts.API.Store.ProductCategories { get }
            var productOptions: MedusaContracts.API.Store.ProductOptions { get }
            var productTags: MedusaContracts.API.Store.ProductTags { get }
            var productTypes: MedusaContracts.API.Store.ProductTypes { get }
            var productVariants: MedusaContracts.API.Store.ProductVariants { get }
            var products: MedusaContracts.API.Store.Products { get }
            var regions: MedusaContracts.API.Store.Regions { get }
            var returnReasons: MedusaContracts.API.Store.ReturnReasons { get }
            var returns: MedusaContracts.API.Store.Returns { get }
            var search: MedusaContracts.API.Store.Search { get }
            var shippingOptions: MedusaContracts.API.Store.ShippingOptions { get }
            var storeCreditAccounts: MedusaContracts.API.Store.StoreCreditAccounts { get }
        }
    }
}

extension MedusaContracts.API.Store: HTTP.Interface {}
