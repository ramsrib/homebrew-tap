class Recall < Formula
  desc "Local-first hybrid search over Claude Code, Codex, and Antigravity sessions"
  homepage "https://github.com/ramsrib/recall-cli"
  version "0.2.0"
  license "MIT"

  # Ollama is deliberately NOT a depends_on. Most people run it as Ollama.app
  # (from ollama.com), and the formula would install a second copy — dragging in
  # python + mlx — that competes with the app's server on :11434. Either install
  # satisfies recall, so the caveats ask for one rather than forcing this one.

  on_macos do
    on_arm do
      url "https://github.com/ramsrib/recall-cli/releases/download/v#{version}/recall_#{version}_darwin_arm64.tar.gz"
      sha256 "94d92c568744ad3d3413e62308ebacba73682ac3daec8b081b1631c9d160a252"
    end
    on_intel do
      url "https://github.com/ramsrib/recall-cli/releases/download/v#{version}/recall_#{version}_darwin_amd64.tar.gz"
      sha256 "1815a8f07bcd9e4d9a7e63dfe581ea7f1305d98308657087eca926360661d3c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ramsrib/recall-cli/releases/download/v#{version}/recall_#{version}_linux_arm64.tar.gz"
      sha256 "c75832aa45d620d9788d52ec138ed6abef2cc2f0af17d94621e5f888bccc69f2"
    end
    on_intel do
      url "https://github.com/ramsrib/recall-cli/releases/download/v#{version}/recall_#{version}_linux_amd64.tar.gz"
      sha256 "c7b70fe11b2d2d6b361dd05cc6ad6eea921ac7b71b5236e0184d4907f3eab027"
    end
  end

  livecheck do
    url "https://github.com/ramsrib/recall-cli/releases/latest"
    strategy :github_latest
  end

  def install
    bin.install "recall"
  end

  def caveats
    <<~EOS
      recall embeds locally via Ollama. If you don't already have it, install it
      either way — Ollama.app from https://ollama.com, or:

        brew install ollama && brew services start ollama

      Then pull the embedding model and build the index (the first index takes a
      while — it reads every session you have):

        ollama pull qwen3-embedding:0.6b
        recall index
        recall "how did I fix that migration"

      Without Ollama, `recall index` still indexes text and embeds later, and
      search falls back to keyword matching. Lexical search needs neither:

        recall "migration" --mode lexical

      The index lives at ~/.config/recall/index.db. Note that `recall summary`
      sends transcript text to the `codex` CLI, so that command does leave your
      machine — see the README's "Privacy & network behavior".
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/recall --version")
  end
end
