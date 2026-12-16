class Ccmeter < Formula
  desc "Subscription usage, context-window and spend-attribution tools for Claude Code, Codex and Gemini"
  homepage "https://github.com/ramsrib/ccmeter"
  url "https://github.com/ramsrib/ccmeter/archive/refs/tags/v0.2.21.tar.gz"
  sha256 "1c96fbe71f76cf66c66caf86466b6369ab8de0531808b6542e018873fcaffea5"
  license "MIT"
  head "https://github.com/ramsrib/ccmeter.git", branch: "main"

  # The tools are TypeScript executed directly — no build step. node runs them
  # via type stripping (>= 22.18; brew's node is well past that). The installed
  # shims prefer bun when the user happens to have it, but node alone suffices,
  # so bun is deliberately not a dependency.
  depends_on "node"

  def install
    # bin/ and src/ must stay siblings: each shim resolves its script as
    # ../src/<name>.ts, following the symlink brew puts in bin/ first.
    libexec.install "bin", "src"
    bin.install_symlink libexec/"bin/ccmeter"
    bin.install_symlink libexec/"bin/ctxmeter"
    bin.install_symlink libexec/"bin/ccburn"
  end

  def caveats
    <<~EOS
      ccmeter asks Claude Code, Codex and agy for their own usage first. Its
      fallback for Claude reads the Claude Code OAuth token from the macOS
      Keychain, which may prompt for access once. Each run appends its readings to
      ~/.local/state/ccmeter/history.jsonl (CCMETER_NO_HISTORY=1 turns it off),
      which ccburn reads. ctxmeter and ccburn need no credentials. Gemini usage
      shows only where the Antigravity CLI (agy) is installed and logged in.
    EOS
  end

  test do
    assert_match "context-window usage", shell_output("#{bin}/ctxmeter --help")
    assert_match "subscription usage", shell_output("#{bin}/ccmeter --help")
    assert_match "usage went", shell_output("#{bin}/ccburn --help")
    assert_match version.to_s, shell_output("#{bin}/ccmeter --version")
  end
end
