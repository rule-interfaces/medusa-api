public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts3.Admin.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            var variants: MedusaContracts3.Admin.Products.Images.Variants { get }
        }
    }
}

extension MedusaContracts3.Admin.Products.Images: HTTP.Interface {}
