public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var delivered: MedusaContracts2.Admin.Events.Delivered { get }
            var failed: MedusaContracts2.Admin.Events.Failed { get }
            var queue: MedusaContracts2.Admin.Events.Queue { get }
            var subscribers: MedusaContracts2.Admin.Events.Subscribers { get }
            var summary: MedusaContracts2.Admin.Events.Summary { get }
        }
    }
}

extension MedusaContracts2.Admin.Events: HTTP.Interface {}
