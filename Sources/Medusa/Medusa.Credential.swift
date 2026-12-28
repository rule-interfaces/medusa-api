extension Medusa {
    @frozen public enum Credential: Hashable, Sendable {
        case key(Medusa.Key)
        case token(Medusa.Token)
    }
}
