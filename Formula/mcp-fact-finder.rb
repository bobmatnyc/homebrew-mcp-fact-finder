class McpFactFinder < Formula
  include Language::Python::Virtualenv

  desc "Semantic fact indexer over markdown knowledge bases with MCP server"
  homepage "https://github.com/bobmatnyc/mcp-fact-finder"
  url "https://files.pythonhosted.org/packages/37/0b/856e595954516107d4ede20979b7d24f19afdc11a4a86fd8583760769deb/mcp_fact_finder-0.1.3.tar.gz"
  sha256 "604ed0b15a3312477ef63315e53f590e149a67f79f3601fea5ed7a23cd4fde4b"
  version "0.1.3"
  license "Elastic-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      To use mcp-fact-finder, you need:
        1. AWS credentials configured (~/.aws/credentials) for Bedrock access
        2. A markdown corpus to index

      Quick start:
        mcp-fact-finder setup --corpus ~/path/to/your/docs
        mcp-fact-finder index --path ~/path/to/your/docs --pass 1
        mcp-fact-finder index --path ~/path/to/your/docs --pass 2

      The MCP server starts automatically when configured in Claude Code.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcp-fact-finder version")
  end
end
