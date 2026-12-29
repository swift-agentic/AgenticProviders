import Agentic
import Schema

#if canImport(FoundationModels)
import FoundationModels

@available(macOS 26.0, *)
@_spi(Testing) public enum AppleFoundationModelResponseFormat {
    case text
    case jsonschema(GenerationSchema)

    @_spi(Testing) public init(
        parsing format: AgentResponseFormat
    ) throws {
        switch format {
        case .text:
            self = .text

        case .jsonschema(let schema):
            self = .jsonschema(
                try AppleFoundationModelGenerationSchemaLowerer.response(
                    schema.jsonvalue
                )
            )
        }
    }
}
#endif
