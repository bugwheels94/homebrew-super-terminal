class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "4.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.1.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "bcbedf064783cdddfee82e6226da587b6042ae029221244b5abc2faa4b17e87f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.1.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5691cf06730404a4244d6f15e1058b515b610104ac15002c29ff1967e058e871"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.1.0/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d81c714162c903c4654dacd813748b40e10c1c62bb64485b099c9c90b62f7c9b"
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
