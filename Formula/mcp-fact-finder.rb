class McpFactFinder < Formula
  include Language::Python::Virtualenv

  desc "Semantic fact indexer over markdown knowledge bases with MCP server"
  homepage "https://github.com/bobmatnyc/mcp-fact-finder"
  url "https://files.pythonhosted.org/packages/43/6c/b9bcb1acb4d940940b06a3e68ef379b09f36240f8d10ea75dbf204e0f3c1/mcp_fact_finder-0.1.2.tar.gz"
  sha256 "b5571f36558d7caa90dbbfb28a3684f2035c45c19e19b4fbf0fb9e9fa90e054d"
  version "0.1.2"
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
