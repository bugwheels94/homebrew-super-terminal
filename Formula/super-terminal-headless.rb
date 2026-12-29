class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "4.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.3.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "290d2b85202b7a7214220e5548675139a0d60ae44901a219ce9b892e697a5f82"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.3.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5ce84a9890eea2e789594b98cc526dd0a4579f6546c3331847e06c38659ddb8d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.3.0/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "05ecfd57832bf93bc588cded4288d0da67b14df2c71122d9c27bd4da2eaf6886"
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
