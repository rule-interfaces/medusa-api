public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts1.Admin.Claims {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inbound: Inbound.Interface, Sendable {
        public protocol Interface {
            var items: MedusaContracts1.Admin.Claims.Inbound.Items { get }
            var shippingMethod: MedusaContracts1.Admin.Claims.Inbound.ShippingMethod { get }
        }
    }
}

extension MedusaContracts1.Admin.Claims.Inbound: HTTP.Interface {}
