cask "temple" do
  version "0.20.0"
  sha256 "f5b3b8fae5cd004ae73421f441d91ada2340518196317ddaebdd9b9dcbd8fb44"

  url "https://github.com/ramsrib/temple/releases/download/v#{version}/Temple-v#{version}-arm64.dmg"
  name "Temple"
  desc "Native app for Claude Code, Codex, and Antigravity sessions"
  homepage "https://github.com/ramsrib/temple"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Temple.app"
  binary "#{appdir}/Temple.app/Contents/Helpers/temple"

  zap trash: [
    "~/Library/Application Support/Temple",
    "~/Library/Caches/com.sriramb.temple",
    "~/Library/Preferences/com.sriramb.temple.plist",
    "~/Library/Saved Application State/com.sriramb.temple.savedState",
  ]
end
