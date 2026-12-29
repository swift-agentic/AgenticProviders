import Agentic
import Primitives

@_spi(Testing) public struct HYAIChatRequest: Sendable, Codable {
    @_spi(Testing) public let model: String
    @_spi(Testing) public let messages: [HYAIChatMessage]
    @_spi(Testing) public let tools: [HYAITool]?
    @_spi(Testing) public let stream: Bool
    @_spi(Testing) public let temperature: Double?
    @_spi(Testing) public let topP: Double?
    @_spi(Testing) public let maxTokens: Int?
    @_spi(Testing) public let stop: [String]?
    /// Streams report usage only when asked (`include_usage`).
    @_spi(Testing) public let streamOptions: HYAIStreamOptions?
    @_spi(Testing) public let hyai: HYAIRouterOptions?
}

@_spi(Testing) public struct HYAIStreamOptions: Sendable, Codable {
    @_spi(Testing) public let includeUsage: Bool
}

/// `GET /v1/models`: the catalog with per-model pricing.
@_spi(Testing) public struct HYAIModelList: Sendable, Codable {
    @_spi(Testing) public let data: [HYAIModelListing]
}

@_spi(Testing) public struct HYAIModelListing: Sendable, Codable {
    @_spi(Testing) public let id: String
    @_spi(Testing) public let pricing: HYAIModelPricing?
}

/// EUR (or `currency`) per million tokens; nil when not published.
@_spi(Testing) public struct HYAIModelPricing: Sendable, Codable {
    @_spi(Testing) public let inputPerMillion: Double?
    @_spi(Testing) public let cachedInputPerMillion: Double?
    @_spi(Testing) public let outputPerMillion: Double?
    @_spi(Testing) public let currency: String?
}

@_spi(Testing) public struct HYAIRouterOptions: Sendable, Codable {
    @_spi(Testing) public let task: HYAITask
    @_spi(Testing) public let policy: HYAIPolicy
}

@_spi(Testing) public struct HYAIChatMessage: Sendable, Codable {
    @_spi(Testing) public let role: String
    @_spi(Testing) public let content: String?
    @_spi(Testing) public let toolCalls: [HYAIToolCall]?
    @_spi(Testing) public let toolCallId: String?
}

@_spi(Testing) public struct HYAITool: Sendable, Codable {
    @_spi(Testing) public let type: String
    @_spi(Testing) public let function: HYAIToolDefinition
}

@_spi(Testing) public struct HYAIToolDefinition: Sendable, Codable {
    @_spi(Testing) public let name: String
    @_spi(Testing) public let description: String
    @_spi(Testing) public let parameters: JSONValue
}

@_spi(Testing) public struct HYAIToolCall: Sendable, Codable {
    @_spi(Testing) public let index: Int?
    @_spi(Testing) public let id: String?
    @_spi(Testing) public let type: String?
    @_spi(Testing) public let function: HYAIFunctionCall?
}

@_spi(Testing) public struct HYAIFunctionCall: Sendable, Codable {
    @_spi(Testing) public let name: String?
    @_spi(Testing) public let arguments: String?
}

@_spi(Testing) public struct HYAIChatCompletionResponse: Sendable, Codable {
    @_spi(Testing) public let model: String?
    @_spi(Testing) public let choices: [HYAIChatCompletionChoice]
    @_spi(Testing) public let usage: HYAIUsage?
}

@_spi(Testing) public struct HYAIChatCompletionChoice: Sendable, Codable {
    @_spi(Testing) public let message: HYAIChatMessage
    @_spi(Testing) public let finishReason: String?
}

@_spi(Testing) public struct HYAIChatCompletionChunk: Sendable, Codable {
    @_spi(Testing) public let model: String?
    @_spi(Testing) public let choices: [HYAIChatCompletionChunkChoice]
    @_spi(Testing) public let usage: HYAIUsage?
}

@_spi(Testing) public struct HYAIChatCompletionChunkChoice: Sendable, Codable {
    @_spi(Testing) public let delta: HYAIChatCompletionDelta
    @_spi(Testing) public let finishReason: String?
}

@_spi(Testing) public struct HYAIChatCompletionDelta: Sendable, Codable {
    @_spi(Testing) public let content: String?
    @_spi(Testing) public let toolCalls: [HYAIToolCall]?
}

/// OpenAI-shaped usage: promptTokens includes cached and cache-created tokens,
/// completionTokens includes reasoning tokens.
@_spi(Testing) public struct HYAIUsage: Sendable, Codable {
    @_spi(Testing) public let promptTokens: Int?
    @_spi(Testing) public let completionTokens: Int?
    @_spi(Testing) public let totalTokens: Int?
    @_spi(Testing) public let promptTokensDetails: HYAIPromptTokensDetails?
    @_spi(Testing) public let completionTokensDetails: HYAICompletionTokensDetails?
}

@_spi(Testing) public struct HYAIPromptTokensDetails: Sendable, Codable {
    @_spi(Testing) public let cachedTokens: Int?
    @_spi(Testing) public let createdCacheTokens: Int?
}

@_spi(Testing) public struct HYAICompletionTokensDetails: Sendable, Codable {
    @_spi(Testing) public let reasoningTokens: Int?
}

extension HYAIUsage {
    /// Normalize to AgentUsage, where inputTokens excludes cache reads and writes.
    @_spi(Testing) public var agentUsage: AgentUsage {
        let cachedRead = promptTokensDetails?.cachedTokens
        let cachedWrite = promptTokensDetails?.createdCacheTokens
        let input = promptTokens.map {
            max(0, $0 - (cachedRead ?? 0) - (cachedWrite ?? 0))
        }

        return .init(
            inputTokens: input,
            outputTokens: completionTokens,
            totalTokens: totalTokens,
            cachedInputReadTokens: cachedRead,
            cachedInputWriteTokens: cachedWrite,
            reasoningOutputTokens: completionTokensDetails?.reasoningTokens
        )
    }
}
