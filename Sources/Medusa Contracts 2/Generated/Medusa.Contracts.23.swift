public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts2.Admin.Exchanges {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inbound: Inbound.Interface, Sendable {
        public protocol Interface {
            var items: MedusaContracts2.Admin.Exchanges.Inbound.Items { get }
            var shippingMethod: MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod { get }
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Inbound: HTTP.Interface {}
