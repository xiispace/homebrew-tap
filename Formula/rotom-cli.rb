class RotomCli < Formula
  desc "CLI for Rotom HTTP change tickets, built for AI agents"
  homepage "https://github.com/xiispace/rotom-cli"
  version "2026.12.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/xiispace/rotom-cli/releases/download/v2026.12.9/rotom-cli-darwin-arm64.tar.gz"
      sha256 "7e76d5ebe7621d3a3b3fa3b9139dd5c3f6e3356790daa2303f2efd93fd80b909"
    end
    on_intel do
      url "https://github.com/xiispace/rotom-cli/releases/download/v2026.12.9/rotom-cli-darwin-amd64.tar.gz"
      sha256 "1f544f5f1d67fdd7a8240be516fb70d148ec5537455ccbce22ffe126ccf8c25e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xiispace/rotom-cli/releases/download/v2026.12.9/rotom-cli-linux-arm64.tar.gz"
      sha256 "07b3b7ff63c2741a86fdca18ee0d59071bb22836c600b0a5d975a2073fa3d057"
    end
    on_intel do
      url "https://github.com/xiispace/rotom-cli/releases/download/v2026.12.9/rotom-cli-linux-amd64.tar.gz"
      sha256 "655664968e0b10d9953f43b20fb7cff72ee696107b9da7b90479cd41f53b2ef7"
    end
  end

  def install
    bin.install "rotom-cli"
    generate_completions_from_executable(bin/"rotom-cli", "completion")
  end

  def caveats
    <<~EOS
      Log in once (a person approves in the browser):
        rotom-cli login --server https://rotom.example.com
      Teach your coding agent the commands:
        rotom-cli install-skill
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rotom-cli --version")
    assert_match "drives a Rotom server", shell_output("#{bin}/rotom-cli --help")
    assert_match "#compdef rotom-cli", shell_output("#{bin}/rotom-cli completion zsh")
    with_env(ROTOM_CLI_CONFIG_DIR: testpath.to_s, ROTOM_SERVER: nil, ROTOM_TOKEN: nil) do
      assert_match "NOT_LOGGED_IN", shell_output("#{bin}/rotom-cli ticket list 2>&1", 3)
    end
  end
end
