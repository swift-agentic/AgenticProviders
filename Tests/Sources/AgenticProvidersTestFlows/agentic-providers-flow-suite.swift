import TestFlows

enum AgenticProvidersFlowSuite {
    static let suite = TestSuite("agentic-providers", title: "AgenticProviders flow tests", tests: [
        Test(ID.native_provider_input_counting, tags: ["openai", "anthropic", "offline", "input-counting"]) {
            try AgenticProvidersFlowTesting.runNativeProviderInputCounting()
        },
        Test(ID.native_provider_sse_framing, tags: ["openai", "anthropic", "offline", "stream", "sse"]) {
            try AgenticProvidersFlowTesting.runNativeProviderSSEFraming()
        },
        Test(ID.native_provider_wire_contracts, tags: ["openai", "anthropic", "offline", "wire"]) {
            try AgenticProvidersFlowTesting.runNativeProviderWireContracts()
        },
        Test(ID.native_provider_continuation, tags: ["openai", "anthropic", "offline", "continuation"]) {
            try AgenticProvidersFlowTesting.runNativeProviderContinuation()
        },
        Test(ID.anthropic_native_stream, tags: ["anthropic", "offline", "stream"]) {
            try AgenticProvidersFlowTesting.runAnthropicNativeStream()
        },
        Test(
            ID.apple_prompt_rendering,
            tags: ["apple", "foundation-models", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runApplePromptRendering()
        },
        Test(
            ID.apple_tool_bridge,
            tags: ["apple", "foundation-models", "tool-use", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runAppleToolBridge()
        },
        Test(
            ID.apple_structured_output_lowering,
            tags: ["apple", "foundation-models", "structured-output", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runAppleStructuredOutputLowering()
        },
        Test(
            ID.apple_model_provider_catalog_realization,
            tags: ["apple", "foundation-models", "model-provider", "model-routing", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runAppleModelProviderCatalogRealization()
        },
        Test(
            ID.ollama_missing_configuration_availability,
            tags: ["ollama", "model-provider", "gateway", "availability", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runOllamaMissingConfigurationAvailability()
        },
        Test(
            ID.hyai_missing_configuration_availability,
            tags: ["hyai", "model-provider", "gateway", "availability", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runHYAIMissingConfigurationAvailability()
        },
        Test(
            ID.hyai_auto_profile_semantics,
            tags: ["hyai", "model-provider", "model-routing", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runHYAIAutoProfileSemantics()
        },
        Test(
            ID.hyai_explicit_model_profile_semantics,
            tags: ["hyai", "model-provider", "model-routing", "physical-model", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runHYAIExplicitModelProfileSemantics()
        },
        Test(
            ID.hyai_curated_catalog_semantics,
            tags: ["hyai", "model-provider", "pricing", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runHYAICuratedCatalogSemantics()
        },
        Test(
            ID.hyai_outgoing_tool_calls,
            tags: ["hyai", "model-provider", "wire", "tool-calls", "offline"]
        ) {
            try AgenticProvidersFlowTesting.runHYAIOutgoingToolCalls()
        },
        Test(
            ID.hyai_buffered_tool_calls,
            tags: ["hyai", "model-provider", "wire", "tool-calls", "offline"]
        ) {
            try AgenticProvidersFlowTesting.runHYAIBufferedToolCalls()
        },
        Test(
            ID.hyai_live_pricing,
            tags: ["hyai", "model-provider", "pricing", "offline"]
        ) {
            try AgenticProvidersFlowTesting.runHYAILivePricing()
        },
        Test(
            ID.hyai_streamed_tool_calls,
            tags: ["hyai", "model-provider", "wire", "tool-calls", "stream", "offline"]
        ) {
            try AgenticProvidersFlowTesting.runHYAIStreamedToolCalls()
        },
        Test(
            ID.bedrock_model_provider_catalog_realization,
            tags: ["aws", "bedrock", "model-provider", "model-routing", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockModelProviderCatalogRealization()
        },
        Test(
            ID.bedrock_multiple_gateway_provider_realization,
            tags: ["aws", "bedrock", "model-provider", "gateway", "multiple-gateways", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockMultipleGatewayProviderRealization()
        },
        Test(
            ID.bedrock_buffered_stream_completion,
            tags: ["aws", "bedrock", "offline", "stream"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockBufferedStreamCompletion()
        },
        Test(
            ID.bedrock_tool_use_stream,
            tags: ["aws", "bedrock", "offline", "tool-use", "stream"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockToolUseStream()
        },
        Test(
            ID.bedrock_tool_result_mapping,
            tags: ["aws", "bedrock", "offline", "tool-use"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockToolResultMapping()
        },
        Test(
            ID.bedrock_model_handle_profile_synthesis,
            tags: ["aws", "bedrock", "model-discovery", "model-routing", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockModelHandleProfileSynthesis()
        },
        Test(
            ID.bedrock_non_streaming_handle_drops_streaming_capability,
            tags: ["aws", "bedrock", "model-discovery", "model-routing", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockNonStreamingHandleDropsStreamingCapability()
        },
        Test(
            ID.bedrock_generic_snapshot_provider_catalog,
            tags: ["aws", "bedrock", "model-discovery", "model-routing", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockGenericSnapshotProviderCatalog()
        },
        Test(
            ID.bedrock_discovery_tool_registration,
            tags: ["aws", "bedrock", "model-discovery", "tools", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockDiscoveryToolRegistration()
        },
        Test(
            ID.bedrock_structured_output_lowering,
            tags: ["aws", "bedrock", "structured-output", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockStructuredOutputLowering()
        },
        Test(
            ID.bedrock_open_schema_lowering,
            tags: ["aws", "bedrock", "structured-output", "offline"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockOpenSchemaLowering()
        },
        Test(
            ID.bedrock_live_nested_profile_api,
            tags: ["aws", "bedrock", "model-discovery", "model-routing", "live"]
        ) {
            try await AgenticProvidersFlowTesting.runBedrockLiveNestedProfileAPI()
        },
        Test(
            ID.hyai_direct_call_probe,
            tags: ["hyai", "tool-use", "live", "direct-call-probe"]
        ) {
            try await AgenticProvidersFlowTesting.runHYAIDirectCallProbe()
        },
        Test(
            ID.anthropic_direct_call_probe,
            tags: ["anthropic", "tool-use", "live", "direct-call-probe"]
        ) {
            try await AgenticProvidersFlowTesting.runAnthropicDirectCallProbe()
        },
    ])
}

extension AgenticProvidersFlowSuite {
    enum ID {
        static let native_provider_input_counting = "native-provider-input-counting"
        static let native_provider_sse_framing = "native-provider-sse-framing"
        static let native_provider_wire_contracts = "native-provider-wire-contracts"
        static let native_provider_continuation = "native-provider-continuation"
        static let anthropic_native_stream = "anthropic-native-stream"
        static let apple_prompt_rendering = "apple-prompt-rendering"
        static let apple_tool_bridge = "apple-tool-bridge"
        static let apple_structured_output_lowering = "apple-structured-output-lowering"
        static let apple_model_provider_catalog_realization = "apple-model-provider-catalog-realization"
        static let ollama_missing_configuration_availability = "ollama-missing-configuration-availability"
        static let hyai_missing_configuration_availability = "hyai-missing-configuration-availability"
        static let hyai_auto_profile_semantics = "hyai-auto-profile-semantics"
        static let hyai_explicit_model_profile_semantics = "hyai-explicit-model-profile-semantics"
        static let hyai_curated_catalog_semantics = "hyai-curated-catalog-semantics"
        static let hyai_outgoing_tool_calls = "hyai-outgoing-tool-calls"
        static let hyai_buffered_tool_calls = "hyai-buffered-tool-calls"
        static let hyai_streamed_tool_calls = "hyai-streamed-tool-calls"
        static let hyai_live_pricing = "hyai-live-pricing"
        static let bedrock_model_provider_catalog_realization = "bedrock-model-provider-catalog-realization"
        static let bedrock_multiple_gateway_provider_realization = "bedrock-multiple-gateway-provider-realization"
        static let bedrock_buffered_stream_completion = "bedrock-buffered-stream-completion"
        static let bedrock_tool_use_stream = "bedrock-tool-use-stream"
        static let bedrock_tool_result_mapping = "bedrock-tool-result-mapping"
        static let bedrock_model_handle_profile_synthesis = "bedrock-model-handle-profile-synthesis"
        static let bedrock_non_streaming_handle_drops_streaming_capability = "bedrock-non-streaming-handle-drops-streaming-capability"
        static let bedrock_generic_snapshot_provider_catalog = "bedrock-generic-snapshot-provider-catalog"
        static let bedrock_discovery_tool_registration = "bedrock-discovery-tool-registration"
        static let bedrock_structured_output_lowering = "bedrock-structured-output-lowering"
        static let bedrock_open_schema_lowering = "bedrock-open-schema-lowering"
        static let bedrock_live_nested_profile_api = "bedrock-live-nested-profile-api"
        static let hyai_direct_call_probe = "hyai-direct-call-probe"
        static let anthropic_direct_call_probe = "anthropic-direct-call-probe"
    }
}
