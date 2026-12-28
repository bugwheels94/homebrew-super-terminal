class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "4.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.2.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "363187115cb95162fd52bb13f437f2ee8757cf0e074053b6496f83e2846b05e4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.2.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9d7e10133a176819ab3a586499a73956f071ce74ec62d5679056139842033424"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.2.0/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "22ed3146098f3ceb811333cec3389e46686e3dd1c249a3431265273ee45eb2c2"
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
