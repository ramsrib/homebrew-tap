class Routines < Formula
  desc "Presence-gated job scheduler - jobs fire when you're active, not on a wall clock"
  homepage "https://github.com/ramsrib/routines"
  version "0.4.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_darwin_arm64.tar.gz"
      sha256 "9162992ca989166734f6e8e73d3d5c731805ff78ed3e5fa47b4b0c580338bc9d"
    end
    on_intel do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_darwin_amd64.tar.gz"
      sha256 "a724e62c985bbe2e48a4b838924de2e32a2c35104d885e00e63d727253e9e92b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_linux_arm64.tar.gz"
      sha256 "041ab91a9ddfa06f5e5451c8ac5b437f53e8ba4bb63e0dc4bf369e8c8b0d1bea"
    end
    on_intel do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_linux_amd64.tar.gz"
      sha256 "af16ce92378ba3048622960553d0aa88ff82c888d4c0d6e50706feab709905d9"
    end
  end

  def install
    bin.install "routines"
  end

  def caveats
    <<~EOS
      Describe your jobs in ~/.config/routines/jobs.toml (see the README for
      the schema), then wire the dispatcher to fire on a schedule — on macOS a
      launchd agent running `routines tick` at login and every 15 minutes.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/routines --version")
  end
end
