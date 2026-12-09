class RotomCli < Formula
  desc "CLI for Rotom HTTP change tickets, built for AI agents"
  homepage "https://github.com/xiispace/rotom-cli"
  version "2026.12.9.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/xiispace/rotom-cli/releases/download/v2026.12.9.1/rotom-cli-darwin-arm64.tar.gz"
      sha256 "fb04e08cb76bfa3460ff9be863a9cd006d8d2b94b8d0a4d76cae60b8ffaaab0b"
    end
    on_intel do
      url "https://github.com/xiispace/rotom-cli/releases/download/v2026.12.9.1/rotom-cli-darwin-amd64.tar.gz"
      sha256 "3abbd85f3e6498f7832c3a42e2997cec9bcf59f9032b51942b6a4c6b9d5dd7ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xiispace/rotom-cli/releases/download/v2026.12.9.1/rotom-cli-linux-arm64.tar.gz"
      sha256 "894d7beb53650d7b4281a05d0b01c38d3b4a619b783f89accc7f0717159715d9"
    end
    on_intel do
      url "https://github.com/xiispace/rotom-cli/releases/download/v2026.12.9.1/rotom-cli-linux-amd64.tar.gz"
      sha256 "922a6b4e84664595114b0902e80f2c285c42fb45e5db8689b5c97723ee6777fc"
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
