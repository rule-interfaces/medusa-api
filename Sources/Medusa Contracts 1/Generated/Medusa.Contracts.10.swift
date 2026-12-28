public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts1.Admin.Claims {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Outbound: Outbound.Interface, Sendable {
        public protocol Interface {
            var items: MedusaContracts1.Admin.Claims.Outbound.Items { get }
            var shippingMethod: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod { get }
        }
    }
}

extension MedusaContracts1.Admin.Claims.Outbound: HTTP.Interface {}
