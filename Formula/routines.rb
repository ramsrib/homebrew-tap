class Routines < Formula
  desc "Presence-gated job scheduler - jobs fire when you're active, not on a wall clock"
  homepage "https://github.com/ramsrib/routines"
  version "0.4.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_darwin_arm64.tar.gz"
      sha256 "c3f3233db96c2edd79cf3bfcbb558d5878f510052c663c81dd6da798e67aefae"
    end
    on_intel do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_darwin_amd64.tar.gz"
      sha256 "9a70b472021b657e5597efbabc47d4891b3a084df35ca9876246bf8e0d84b8bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_linux_arm64.tar.gz"
      sha256 "bb26dc64db79eaf013cfa59c49cfa66c46ed6b852ae37459266dc71227cc9410"
    end
    on_intel do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_linux_amd64.tar.gz"
      sha256 "0f978eef56949c5162def7e01d7900898dda67b5bc0db5027ddde11766266833"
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
