public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Medusa_Contracts_1
public import Medusa_Contracts_2
public import Medusa_Contracts_3
public import Medusa_Contracts_4
public import Medusa_Contracts_5

extension MedusaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            var apiKeys: MedusaContracts1.Admin.ApiKeys { get }
            var auditLogs: MedusaContracts1.Admin.AuditLogs { get }
            var campaigns: MedusaContracts1.Admin.Campaigns { get }
            var claims: MedusaContracts1.Admin.Claims { get }
            var collections: MedusaContracts1.Admin.Collections { get }
            var currencies: MedusaContracts1.Admin.Currencies { get }
            var customerGroups: MedusaContracts1.Admin.CustomerGroups { get }
            var customers: MedusaContracts1.Admin.Customers { get }
            var draftOrders: MedusaContracts2.Admin.DraftOrders { get }
            var events: MedusaContracts2.Admin.Events { get }
            var exchanges: MedusaContracts2.Admin.Exchanges { get }
            var featureFlags: MedusaContracts2.Admin.FeatureFlags { get }
            var fulfillmentProviders: MedusaContracts2.Admin.FulfillmentProviders { get }
            var fulfillmentSets: MedusaContracts2.Admin.FulfillmentSets { get }
            var fulfillments: MedusaContracts2.Admin.Fulfillments { get }
            var giftCards: MedusaContracts2.Admin.GiftCards { get }
            var index: MedusaContracts2.Admin.Index { get }
            var inventoryItems: MedusaContracts2.Admin.InventoryItems { get }
            var invites: MedusaContracts2.Admin.Invites { get }
            var layouts: MedusaContracts2.Admin.Layouts { get }
            var locales: MedusaContracts2.Admin.Locales { get }
            var modules: MedusaContracts2.Admin.Modules { get }
            var notifications: MedusaContracts2.Admin.Notifications { get }
            var orderChanges: MedusaContracts2.Admin.OrderChanges { get }
            var orderEdits: MedusaContracts2.Admin.OrderEdits { get }
            var orders: MedusaContracts3.Admin.Orders { get }
            var paymentCollections: MedusaContracts3.Admin.PaymentCollections { get }
            var payments: MedusaContracts3.Admin.Payments { get }
            var plugins: MedusaContracts3.Admin.Plugins { get }
            var priceLists: MedusaContracts3.Admin.PriceLists { get }
            var pricePreferences: MedusaContracts3.Admin.PricePreferences { get }
            var productCategories: MedusaContracts3.Admin.ProductCategories { get }
            var productOptions: MedusaContracts3.Admin.ProductOptions { get }
            var productTags: MedusaContracts3.Admin.ProductTags { get }
            var productTypes: MedusaContracts3.Admin.ProductTypes { get }
            var productVariants: MedusaContracts3.Admin.ProductVariants { get }
            var products: MedusaContracts3.Admin.Products { get }
            var promotions: MedusaContracts4.Admin.Promotions { get }
            var propertyLabels: MedusaContracts4.Admin.PropertyLabels { get }
            var refundReasons: MedusaContracts4.Admin.RefundReasons { get }
            var regions: MedusaContracts4.Admin.Regions { get }
            var reservations: MedusaContracts4.Admin.Reservations { get }
            var returnReasons: MedusaContracts4.Admin.ReturnReasons { get }
            var returns: MedusaContracts4.Admin.Returns { get }
            var salesChannels: MedusaContracts4.Admin.SalesChannels { get }
            var search: MedusaContracts4.Admin.Search { get }
            var searchIndexes: MedusaContracts4.Admin.SearchIndexes { get }
            var shippingOptionTypes: MedusaContracts4.Admin.ShippingOptionTypes { get }
            var shippingOptions: MedusaContracts4.Admin.ShippingOptions { get }
            var shippingProfiles: MedusaContracts5.Admin.ShippingProfiles { get }
            var stockLocations: MedusaContracts5.Admin.StockLocations { get }
            var storeCreditAccounts: MedusaContracts5.Admin.StoreCreditAccounts { get }
            var stores: MedusaContracts5.Admin.Stores { get }
            var taxProviders: MedusaContracts5.Admin.TaxProviders { get }
            var taxRates: MedusaContracts5.Admin.TaxRates { get }
            var taxRegions: MedusaContracts5.Admin.TaxRegions { get }
            var translations: MedusaContracts5.Admin.Translations { get }
            var uploads: MedusaContracts5.Admin.Uploads { get }
            var users: MedusaContracts5.Admin.Users { get }
            var views: MedusaContracts5.Admin.Views { get }
            var workflowsExecutions: MedusaContracts5.Admin.WorkflowsExecutions { get }
        }
    }
}

extension MedusaContracts.API.Admin: HTTP.Interface {}

extension MedusaContracts.API.Admin {
    public typealias ApiKeys = MedusaContracts1.Admin.ApiKeys
}

extension MedusaContracts.API.Admin {
    public typealias AuditLogs = MedusaContracts1.Admin.AuditLogs
}

extension MedusaContracts.API.Admin {
    public typealias Campaigns = MedusaContracts1.Admin.Campaigns
}

extension MedusaContracts.API.Admin {
    public typealias Claims = MedusaContracts1.Admin.Claims
}

extension MedusaContracts.API.Admin {
    public typealias Collections = MedusaContracts1.Admin.Collections
}

extension MedusaContracts.API.Admin {
    public typealias Currencies = MedusaContracts1.Admin.Currencies
}

extension MedusaContracts.API.Admin {
    public typealias CustomerGroups = MedusaContracts1.Admin.CustomerGroups
}

extension MedusaContracts.API.Admin {
    public typealias Customers = MedusaContracts1.Admin.Customers
}

extension MedusaContracts.API.Admin {
    public typealias DraftOrders = MedusaContracts2.Admin.DraftOrders
}

extension MedusaContracts.API.Admin {
    public typealias Events = MedusaContracts2.Admin.Events
}

extension MedusaContracts.API.Admin {
    public typealias Exchanges = MedusaContracts2.Admin.Exchanges
}

extension MedusaContracts.API.Admin {
    public typealias FeatureFlags = MedusaContracts2.Admin.FeatureFlags
}

extension MedusaContracts.API.Admin {
    public typealias FulfillmentProviders = MedusaContracts2.Admin.FulfillmentProviders
}

extension MedusaContracts.API.Admin {
    public typealias FulfillmentSets = MedusaContracts2.Admin.FulfillmentSets
}

extension MedusaContracts.API.Admin {
    public typealias Fulfillments = MedusaContracts2.Admin.Fulfillments
}

extension MedusaContracts.API.Admin {
    public typealias GiftCards = MedusaContracts2.Admin.GiftCards
}

extension MedusaContracts.API.Admin {
    public typealias Index = MedusaContracts2.Admin.Index
}

extension MedusaContracts.API.Admin {
    public typealias InventoryItems = MedusaContracts2.Admin.InventoryItems
}

extension MedusaContracts.API.Admin {
    public typealias Invites = MedusaContracts2.Admin.Invites
}

extension MedusaContracts.API.Admin {
    public typealias Layouts = MedusaContracts2.Admin.Layouts
}

extension MedusaContracts.API.Admin {
    public typealias Locales = MedusaContracts2.Admin.Locales
}

extension MedusaContracts.API.Admin {
    public typealias Modules = MedusaContracts2.Admin.Modules
}

extension MedusaContracts.API.Admin {
    public typealias Notifications = MedusaContracts2.Admin.Notifications
}

extension MedusaContracts.API.Admin {
    public typealias OrderChanges = MedusaContracts2.Admin.OrderChanges
}

extension MedusaContracts.API.Admin {
    public typealias OrderEdits = MedusaContracts2.Admin.OrderEdits
}

extension MedusaContracts.API.Admin {
    public typealias Orders = MedusaContracts3.Admin.Orders
}

extension MedusaContracts.API.Admin {
    public typealias PaymentCollections = MedusaContracts3.Admin.PaymentCollections
}

extension MedusaContracts.API.Admin {
    public typealias Payments = MedusaContracts3.Admin.Payments
}

extension MedusaContracts.API.Admin {
    public typealias Plugins = MedusaContracts3.Admin.Plugins
}

extension MedusaContracts.API.Admin {
    public typealias PriceLists = MedusaContracts3.Admin.PriceLists
}

extension MedusaContracts.API.Admin {
    public typealias PricePreferences = MedusaContracts3.Admin.PricePreferences
}

extension MedusaContracts.API.Admin {
    public typealias ProductCategories = MedusaContracts3.Admin.ProductCategories
}

extension MedusaContracts.API.Admin {
    public typealias ProductOptions = MedusaContracts3.Admin.ProductOptions
}

extension MedusaContracts.API.Admin {
    public typealias ProductTags = MedusaContracts3.Admin.ProductTags
}

extension MedusaContracts.API.Admin {
    public typealias ProductTypes = MedusaContracts3.Admin.ProductTypes
}

extension MedusaContracts.API.Admin {
    public typealias ProductVariants = MedusaContracts3.Admin.ProductVariants
}

extension MedusaContracts.API.Admin {
    public typealias Products = MedusaContracts3.Admin.Products
}

extension MedusaContracts.API.Admin {
    public typealias Promotions = MedusaContracts4.Admin.Promotions
}

extension MedusaContracts.API.Admin {
    public typealias PropertyLabels = MedusaContracts4.Admin.PropertyLabels
}

extension MedusaContracts.API.Admin {
    public typealias RefundReasons = MedusaContracts4.Admin.RefundReasons
}

extension MedusaContracts.API.Admin {
    public typealias Regions = MedusaContracts4.Admin.Regions
}

extension MedusaContracts.API.Admin {
    public typealias Reservations = MedusaContracts4.Admin.Reservations
}

extension MedusaContracts.API.Admin {
    public typealias ReturnReasons = MedusaContracts4.Admin.ReturnReasons
}

extension MedusaContracts.API.Admin {
    public typealias Returns = MedusaContracts4.Admin.Returns
}

extension MedusaContracts.API.Admin {
    public typealias SalesChannels = MedusaContracts4.Admin.SalesChannels
}

extension MedusaContracts.API.Admin {
    public typealias Search = MedusaContracts4.Admin.Search
}

extension MedusaContracts.API.Admin {
    public typealias SearchIndexes = MedusaContracts4.Admin.SearchIndexes
}

extension MedusaContracts.API.Admin {
    public typealias ShippingOptionTypes = MedusaContracts4.Admin.ShippingOptionTypes
}

extension MedusaContracts.API.Admin {
    public typealias ShippingOptions = MedusaContracts4.Admin.ShippingOptions
}

extension MedusaContracts.API.Admin {
    public typealias ShippingProfiles = MedusaContracts5.Admin.ShippingProfiles
}

extension MedusaContracts.API.Admin {
    public typealias StockLocations = MedusaContracts5.Admin.StockLocations
}

extension MedusaContracts.API.Admin {
    public typealias StoreCreditAccounts = MedusaContracts5.Admin.StoreCreditAccounts
}

extension MedusaContracts.API.Admin {
    public typealias Stores = MedusaContracts5.Admin.Stores
}

extension MedusaContracts.API.Admin {
    public typealias TaxProviders = MedusaContracts5.Admin.TaxProviders
}

extension MedusaContracts.API.Admin {
    public typealias TaxRates = MedusaContracts5.Admin.TaxRates
}

extension MedusaContracts.API.Admin {
    public typealias TaxRegions = MedusaContracts5.Admin.TaxRegions
}

extension MedusaContracts.API.Admin {
    public typealias Translations = MedusaContracts5.Admin.Translations
}

extension MedusaContracts.API.Admin {
    public typealias Uploads = MedusaContracts5.Admin.Uploads
}

extension MedusaContracts.API.Admin {
    public typealias Users = MedusaContracts5.Admin.Users
}

extension MedusaContracts.API.Admin {
    public typealias Views = MedusaContracts5.Admin.Views
}

extension MedusaContracts.API.Admin {
    public typealias WorkflowsExecutions = MedusaContracts5.Admin.WorkflowsExecutions
}
