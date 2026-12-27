class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "4.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.1/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "b28ebe8480b1cade7448ca7d15d25b4b0777260d472327dbe785e609bb3de22f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.1/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cc4ce008f95096087d12c5587f1bc1b6f4834b8a693d273cb2502e5c663ac7ac"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.1/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "052c4763c05a1930291744c2017e0c0d01ae442168b643dfe5d1b1a7d90028ac"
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
