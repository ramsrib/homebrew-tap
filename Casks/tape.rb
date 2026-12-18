cask "tape" do
  version "0.1.0"
  sha256 :no_check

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
  # Steps run sandboxed with HOME pointing at a throwaway directory, so the
  # real home is spelled out, and uv is pointed at the real cache and Python
  # installs (otherwise the venv would link a Python that is deleted).
  postflight_steps do
    if_path_exists ".tape/engine/pyproject.toml", base: :home do
      run "/bin/sh",
          args:           ["-c",
                           "cd /Users/{{user}}/.tape/engine && " \
                           "(/usr/bin/git fetch --depth 1 origin tag v{{version}} && " \
                           "/usr/bin/git checkout -q v{{version}} && " \
                           "{{HOMEBREW_PREFIX}}/bin/uv sync --extra local) || true"],
          env:            {
            "UV_CACHE_DIR"          => "/Users/{{user}}/.cache/uv",
            "UV_PYTHON_INSTALL_DIR" => "/Users/{{user}}/.local/share/uv/python",
          },
          print_stderr:   false,
          writable_paths: [".tape", ".cache/uv", ".local/share/uv"],
          writable_base:  :home,
          network_access: true
    end
    unless_path_exists ".tape/engine/pyproject.toml", base: :home do
      run "/bin/sh",
          args:           ["-c",
                           "/usr/bin/git clone --depth 1 --branch v{{version}} " \
                           "https://github.com/ramsrib/tape /Users/{{user}}/.tape/engine && " \
                           "cd /Users/{{user}}/.tape/engine && {{HOMEBREW_PREFIX}}/bin/uv sync --extra local"],
          env:            {
            "UV_CACHE_DIR"          => "/Users/{{user}}/.cache/uv",
            "UV_PYTHON_INSTALL_DIR" => "/Users/{{user}}/.local/share/uv/python",
          },
          print_stderr:   false,
          writable_paths: [".tape", ".cache/uv", ".local/share/uv"],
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
