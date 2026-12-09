class Routines < Formula
  desc "Presence-gated job scheduler - jobs fire when you're active, not on a wall clock"
  homepage "https://github.com/ramsrib/routines"
  version "0.3.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_darwin_arm64.tar.gz"
      sha256 "9ecd9e21ec9c9f037dbb294274637a4cc09e633ba5720b7e10b3ce58d2cba77a"
    end
    on_intel do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_darwin_amd64.tar.gz"
      sha256 "af0b414e9dd95cbe6516a130174e619808dcc9ac928ec16eef700f65012af2d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_linux_arm64.tar.gz"
      sha256 "bc1bd4c7ff6a445916f9258048368679db67b0a3595041c3bcde6d877d095d9f"
    end
    on_intel do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_linux_amd64.tar.gz"
      sha256 "fc9bfd49c86cb9dd074917d44f57a8ca3d1164c49f0b85e8468307253e5681b2"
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
