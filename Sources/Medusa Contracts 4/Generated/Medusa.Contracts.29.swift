public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts4.Admin.ShippingOptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts4.Admin.ShippingOptions.Rules.Batch { get }
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Rules: HTTP.Interface {}
