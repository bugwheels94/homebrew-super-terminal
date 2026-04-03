class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "2.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.3.1/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "e3ebed7465b270101039e1c1c4d379f6833eef0876226fdffcfabcbbd461be60"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.3.1/super-terminal-headless-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49a54ca2a482867ad1ca60d22e5dda463fe5321b92c684a667b45fb4b74aa165"
    end
  end

  def install
    bin.install "super-terminal-headless"
  end

  test do
    assert_match "super-terminal", shell_output("#{bin}/super-terminal-headless --help")
  end
end
