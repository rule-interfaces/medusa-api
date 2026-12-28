#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Medusa
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MedusaContracts.API.Auth.Mfa.Challenges.Verify.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Auth.Mfa.Challenges.Verify.route) }
            Self.record("MedusaContracts.API.Auth.Mfa.Factors.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Mfa.Factors.Get.route) }
            Self.record("MedusaContracts.API.Auth.Mfa.Factors.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Mfa.Factors.Create.route) }
            Self.record("MedusaContracts.API.Auth.Mfa.Factors.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Mfa.Factors.Delete.route) }
            Self.record("MedusaContracts.API.Auth.Mfa.Factors.Verify.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Auth.Mfa.Factors.Verify.route) }
            Self.record("MedusaContracts.API.Auth.Mfa.RecoveryCodes.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Mfa.RecoveryCodes.Create.route) }
            Self.record("MedusaContracts.API.Auth.Session.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Session.Create.route) }
            Self.record("MedusaContracts.API.Auth.Session.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Session.Delete.route) }
            Self.record("MedusaContracts.API.Auth.Token.Refresh.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Token.Refresh.Create.route) }
            Self.record("MedusaContracts.API.Auth.User.Providers.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.User.Providers.Get.route) }
            Self.record("MedusaContracts.API.Auth.User.Authenticate.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.User.Authenticate.route) }
            Self.record("MedusaContracts.API.Auth.User.Callback.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Auth.User.Callback.route) }
            Self.record("MedusaContracts.API.Auth.User.Register.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Auth.User.Register.route) }
            Self.record("MedusaContracts.API.Auth.User.ResetPassword.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Auth.User.ResetPassword.route) }
            Self.record("MedusaContracts.API.Auth.User.Update.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Auth.User.Update.route) }
            Self.record("MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm.Create.route", expected: 2) {
                Benchmark.consume(MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm.Create.route)
            }
            Self.record("MedusaContracts.API.Auth.Customer.Providers.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Customer.Providers.Get.route) }
            Self.record("MedusaContracts.API.Auth.Customer.Authenticate.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Customer.Authenticate.route) }
            Self.record("MedusaContracts.API.Auth.Customer.Callback.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Auth.Customer.Callback.route) }
            Self.record("MedusaContracts.API.Auth.Customer.Register.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Auth.Customer.Register.route) }
            Self.record("MedusaContracts.API.Auth.Customer.ResetPassword.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Auth.Customer.ResetPassword.route) }
            Self.record("MedusaContracts.API.Auth.Customer.Update.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Auth.Customer.Update.route) }
            Self.record("MedusaContracts.API.Auth.Verification.Confirm.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Verification.Confirm.Create.route) }
            Self.record("MedusaContracts.API.Auth.Verification.Request.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Auth.Verification.Request.Create.route) }
            Self.record("MedusaContracts.API.Auth.UserAuthProvider.route", expected: 4) { Benchmark.consume(MedusaContracts.API.Auth.UserAuthProvider.route) }
            Self.record("MedusaContracts.API.Store.Carts.GiftCards.Create.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.GiftCards.Create.route) }
            Self.record("MedusaContracts.API.Store.Carts.GiftCards.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.GiftCards.Delete.route) }
            Self.record("MedusaContracts.API.Store.Carts.LineItems.Create.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.LineItems.Create.route) }
            Self.record("MedusaContracts.API.Store.Carts.LineItems.Update.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.LineItems.Update.route) }
            Self.record("MedusaContracts.API.Store.Carts.LineItems.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.LineItems.Delete.route) }
            Self.record("MedusaContracts.API.Store.Carts.Promotions.Create.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.Promotions.Create.route) }
            Self.record("MedusaContracts.API.Store.Carts.Promotions.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.Promotions.Delete.route) }
            Self.record("MedusaContracts.API.Store.Carts.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Carts.Create.route) }
            Self.record("MedusaContracts.API.Store.Carts.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Carts.Get.route) }
            Self.record("MedusaContracts.API.Store.Carts.Update.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Carts.Update.route) }
            Self.record("MedusaContracts.API.Store.Carts.Complete.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.Complete.route) }
            Self.record("MedusaContracts.API.Store.Carts.Customer.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.Customer.route) }
            Self.record("MedusaContracts.API.Store.Carts.ShippingMethods.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.ShippingMethods.route) }
            Self.record("MedusaContracts.API.Store.Carts.StoreCredits.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.StoreCredits.route) }
            Self.record("MedusaContracts.API.Store.Carts.Taxes.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Carts.Taxes.route) }
            Self.record("MedusaContracts.API.Store.Collections.List.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Collections.List.route) }
            Self.record("MedusaContracts.API.Store.Collections.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Collections.Get.route) }
            Self.record("MedusaContracts.API.Store.Currencies.List.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Currencies.List.route) }
            Self.record("MedusaContracts.API.Store.Currencies.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Currencies.Get.route) }
            Self.record("MedusaContracts.API.Store.Customers.Me.Addresses.List.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Customers.Me.Addresses.List.route) }
            Self.record("MedusaContracts.API.Store.Customers.Me.Addresses.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Customers.Me.Addresses.Create.route) }
            Self.record("MedusaContracts.API.Store.Customers.Me.Addresses.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Customers.Me.Addresses.Get.route) }
            Self.record("MedusaContracts.API.Store.Customers.Me.Addresses.Update.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Customers.Me.Addresses.Update.route) }
            Self.record("MedusaContracts.API.Store.Customers.Me.Addresses.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Customers.Me.Addresses.Delete.route) }
            Self.record("MedusaContracts.API.Store.Customers.Me.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Customers.Me.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MedusaContracts.API.Store.Customers.Me.Update.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Customers.Me.Update.route) }
            Self.record("MedusaContracts.API.Store.Customers.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Customers.Create.route) }
            Self.record("MedusaContracts.API.Store.GiftCards.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.GiftCards.Get.route) }
            Self.record("MedusaContracts.API.Store.Locales.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Locales.Get.route) }
            Self.record("MedusaContracts.API.Store.Orders.Transfer.Accept.Create.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Orders.Transfer.Accept.Create.route) }
            Self.record("MedusaContracts.API.Store.Orders.Transfer.Cancel.Create.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Orders.Transfer.Cancel.Create.route) }
            Self.record("MedusaContracts.API.Store.Orders.Transfer.Decline.Create.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Orders.Transfer.Decline.Create.route) }
            Self.record("MedusaContracts.API.Store.Orders.Transfer.Request.Create.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.Orders.Transfer.Request.Create.route) }
            Self.record("MedusaContracts.API.Store.Orders.List.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Orders.List.route) }
            Self.record("MedusaContracts.API.Store.Orders.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Orders.Get.route) }
            Self.record("MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Create.route", expected: 4) {
                Benchmark.consume(MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Create.route)
            }
            Self.record("MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Update.route", expected: 4) {
                Benchmark.consume(MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Update.route)
            }
            Self.record("MedusaContracts.API.Store.PaymentCollections.Create.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.PaymentCollections.Create.route) }
            Self.record("MedusaContracts.API.Store.PaymentProviders.List.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.PaymentProviders.List.route) }
            Self.record("MedusaContracts.API.Store.ProductCategories.List.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.ProductCategories.List.route) }
            Self.record("MedusaContracts.API.Store.ProductCategories.Get.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.ProductCategories.Get.route) }
            Self.record("MedusaContracts.API.Store.ProductOptions.List.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.ProductOptions.List.route) }
            Self.record("MedusaContracts.API.Store.ProductOptions.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.ProductOptions.Get.route) }
            Self.record("MedusaContracts.API.Store.ProductTags.List.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.ProductTags.List.route) }
            Self.record("MedusaContracts.API.Store.ProductTags.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.ProductTags.Get.route) }
            Self.record("MedusaContracts.API.Store.ProductTypes.List.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.ProductTypes.List.route) }
            Self.record("MedusaContracts.API.Store.ProductTypes.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.ProductTypes.Get.route) }
            Self.record("MedusaContracts.API.Store.ProductVariants.List.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.ProductVariants.List.route) }
            Self.record("MedusaContracts.API.Store.Products.List.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Products.List.route) }
            Self.record("MedusaContracts.API.Store.Products.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Products.Get.route) }
            Self.record("MedusaContracts.API.Store.Regions.List.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Regions.List.route) }
            Self.record("MedusaContracts.API.Store.Regions.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Regions.Get.route) }
            Self.record("MedusaContracts.API.Store.ReturnReasons.List.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.ReturnReasons.List.route) }
            Self.record("MedusaContracts.API.Store.ReturnReasons.Get.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.ReturnReasons.Get.route) }
            Self.record("MedusaContracts.API.Store.Returns.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Returns.Create.route) }
            Self.record("MedusaContracts.API.Store.Search.Create.route", expected: 2) { Benchmark.consume(MedusaContracts.API.Store.Search.Create.route) }
            Self.record("MedusaContracts.API.Store.ShippingOptions.Get.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.ShippingOptions.Get.route) }
            Self.record("MedusaContracts.API.Store.ShippingOptions.Calculate.route", expected: 4) { Benchmark.consume(MedusaContracts.API.Store.ShippingOptions.Calculate.route) }
            Self.record("MedusaContracts.API.Store.StoreCreditAccounts.Claim.Create.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.StoreCreditAccounts.Claim.Create.route) }
            Self.record("MedusaContracts.API.Store.StoreCreditAccounts.List.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.StoreCreditAccounts.List.route) }
            Self.record("MedusaContracts.API.Store.StoreCreditAccounts.Get.route", expected: 3) { Benchmark.consume(MedusaContracts.API.Store.StoreCreditAccounts.Get.route) }
        }
    }
#endif
