cask "tape" do
  version "0.1.0"
  sha256 "770f7be8cb95252327a996ffdcd38dc969a23130e55ada8a3a186311e07ff1db"

  url "https://github.com/ramsrib/tape/releases/download/v#{version}/Tape-#{version}-darwin-arm64.zip"
  name "tape"
  desc "Local-first, bot-free meeting recorder — audio in, Markdown notes out"
  homepage "https://github.com/ramsrib/tape"

  depends_on arch: :arm64
  depends_on formula: "ffmpeg"
  depends_on formula: "speexdsp"
  depends_on formula: "uv"
  depends_on macos: :sequoia

  app "Tape.app"
  binary "#{appdir}/Tape.app/Contents/Helpers/tapecap"

  # The engine is pinned to this release's tag, never a moving branch, so a
  # broken main can't affect installs or upgrades.
  # Steps run sandboxed with HOME pointing at a throwaway directory, so we
  # resolve the user's real home and keep uv's cache and managed Python inside
  # ~/.tape/ (a single writable root that works even on fresh macOS accounts).
  postflight_steps do
    if_path_exists ".tape/engine/pyproject.toml", base: :home do
      run "/bin/sh",
          args:           ["-ec",
                           'H=$(/usr/bin/dscl . -read "/Users/{{user}}" NFSHomeDirectory 2>/dev/null | ' \
                           'awk "{print \$2}"); H="${H:-/Users/{{user}}}"; ' \
                           'export UV_CACHE_DIR="$H/.tape/uv-cache" UV_PYTHON_INSTALL_DIR="$H/.tape/uv-python"; ' \
                           'cd "$H/.tape/engine" && ' \
                           '/usr/bin/git fetch --depth 1 origin "refs/tags/v{{version}}:refs/tags/v{{version}}" && ' \
                           '/usr/bin/git checkout -q --force "v{{version}}" && ' \
                           "{{HOMEBREW_PREFIX}}/bin/uv sync --locked --python 3.12 --extra local"],
          writable_paths: [".tape"],
          writable_base:  :home,
          network_access: true
    end
    unless_path_exists ".tape/engine/pyproject.toml", base: :home do
      run "/bin/sh",
          args:           ["-ec",
                           'H=$(/usr/bin/dscl . -read "/Users/{{user}}" NFSHomeDirectory 2>/dev/null | ' \
                           'awk "{print \$2}"); H="${H:-/Users/{{user}}}"; ' \
                           'export UV_CACHE_DIR="$H/.tape/uv-cache" UV_PYTHON_INSTALL_DIR="$H/.tape/uv-python"; ' \
                           '/usr/bin/git clone --depth 1 --branch "v{{version}}" ' \
                           'https://github.com/ramsrib/tape "$H/.tape/engine" && ' \
                           'cd "$H/.tape/engine" && ' \
                           "{{HOMEBREW_PREFIX}}/bin/uv sync --locked --python 3.12 --extra local"],
          writable_paths: [".tape"],
          writable_base:  :home,
          network_access: true
    end
  end

  zap trash: "~/.tape"

  caveats <<~EOS
    First run prompts for three one-time permissions: Microphone,
    System Audio Recording Only, and Documents folder access.

    First local transcription downloads the Parakeet MLX model (~2.3GB).
    The engine lives in ~/.tape/engine, pinned to this release's tag and
    updated automatically on brew upgrade.
  EOS
end
