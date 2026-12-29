import Agentic
import Foundation

@_spi(Testing) public enum AppleFoundationModelSelectedModel: Sendable, Hashable {
    case system

    @_spi(Testing) public init(
        parsing rawValue: String
    ) throws {
        let value = rawValue.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        switch value {
        case "", "default", "system", "system.default":
            self = .system

        default:
            throw AppleFoundationModelError.namedModelUnsupported(
                value
            )
        }
    }
}

/// Parsed, retained Apple invocation state.
///
/// Generic Agentic route/request semantics are interpreted exactly once when
/// this value is created. Provider execution consumes this stronger value
/// rather than repeatedly inspecting weak strings or unsupported content.
@_spi(Testing) public struct AppleFoundationModelInvocation: Sendable {
    @_spi(Testing) public let request: AgentRequest
    @_spi(Testing) public let model: AppleFoundationModelSelectedModel
    @_spi(Testing) public let selectedModelIdentifier: String
    @_spi(Testing) public let context: AgentModelInvocationContext

    @_spi(Testing) public init(
        parsing request: AgentRequest,
        route: AgentModelRoute,
        context: AgentModelInvocationContext
    ) throws {
        let resources = request.messages.flatMap {
            $0.content.resources
        }

        guard resources.isEmpty else {
            throw AppleFoundationModelError.resourcesUnsupported(
                resources.map(\.id)
            )
        }

        self.request = request
        self.model = try AppleFoundationModelSelectedModel(
            parsing: route.profile.model
        )
        self.selectedModelIdentifier = route.profile.model
        self.context = context
    }
}
