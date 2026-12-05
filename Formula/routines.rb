class Routines < Formula
  desc "Presence-gated job scheduler - jobs fire when you're active, not on a wall clock"
  homepage "https://github.com/ramsrib/routines"
  version "0.2.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_darwin_arm64.tar.gz"
      sha256 "eacfa3c04bdabe0394c3b9f0fd2c14385c77e2124afab4a8de6fdae519245fe0"
    end
    on_intel do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_darwin_amd64.tar.gz"
      sha256 "3e57a783ed94afc61115034b198afbf2903baedb0e3ac830d47a53f1fd695ab7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_linux_arm64.tar.gz"
      sha256 "d6708eb02cd6f9199f7f59f93c9ee71ffa775c0f6ab6b96911b973a65f551bf0"
    end
    on_intel do
      url "https://github.com/ramsrib/routines/releases/download/v#{version}/routines_#{version}_linux_amd64.tar.gz"
      sha256 "4df60cee3a85597cd3f95c702416ab3dfba1a08400185f4a9d1f10385ecd14ad"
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
