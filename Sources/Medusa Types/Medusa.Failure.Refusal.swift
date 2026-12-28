import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Medusa.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Medusa.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Medusa.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Medusa.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Medusa.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Medusa.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, type: explanation?.kind, code: explanation?.code, reason: explanation?.message)
    }

    public func serialize(_ output: Medusa.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let type, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || type != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Medusa.Failure.Explanation.coder.serialize(Medusa.Failure.Explanation(kind: type, code: code, message: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Medusa.Failure.Refusal: Swift.Equatable {}
extension Medusa.Failure.Refusal: Swift.Hashable {}
