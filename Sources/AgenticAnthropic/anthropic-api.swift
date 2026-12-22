import Foundation

public enum AnthropicAPI {
    public static let endpoint = "https://api.anthropic.com"
    public static let api_key_symbol = "ANTHROPIC_API_KEY"
    public static let version = "2026-10-21"
    /// Beta that accepts `thinking.block_binding` on a request.
    public static let thinkingBindingControls = "thinking-binding-controls-2026-08-01"
}
