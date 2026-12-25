import TestFlows

@main
struct AgenticProvidersFlowTesting {
    static func main() async {
        await TestFlowCLI.run(AgenticProvidersFlowSuite.suite)
    }
}
