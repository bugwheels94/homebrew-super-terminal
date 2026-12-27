class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "4.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "4741febc89e88b3f3cb6358ee730998caf3befeab6e8cbdd722b77209a84b62d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c3a10f275876fd2df9cfef05397dbc264cd17d343da2e60ba224f23799cd104"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7b0f4f6a852e3e7f1de6acdcf6967ccc682d6b0e86bf8bb37944fa29737c8cd3"
    end
  end

  def install
    bin.install "super-terminal-headless"
  end

  def caveats
    <<~CAVEATS
      To let Claude Code sessions report to Super Terminal's message bus, run:
        curl -fsSL https://raw.githubusercontent.com/bugwheels94/super-terminal/master/install.sh | sh -s -- --no-binary --claude-hooks
    CAVEATS
  end

  service do
    run [opt_bin/"super-terminal-headless"]
    keep_alive true
    working_dir var
    log_path var/"log/super-terminal-headless.log"
    error_log_path var/"log/super-terminal-headless.log"
  end

  test do
    assert_match "super-terminal", shell_output("#{bin}/super-terminal-headless --help")
  end
end
