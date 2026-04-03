class SuperTerminal < Formula
  desc "Terminal management server with PTY support, WebSocket protocol, and SQLite persistence"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "2.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.1.0/super-terminal-server-aarch64-apple-darwin.tar.gz"
      sha256 "48edc6c66f83c7cea02026c68a57309425fc9a0db24c0ad25aae029a20196d80"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.1.0/super-terminal-server-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1d344d020d7cb3531efbb2244510006f1660d9ffdf801a39b60d884647269f5"
    end
  end

  def install
    bin.install "super-terminal"
  end

  test do
    assert_match "super-terminal", shell_output("#{bin}/super-terminal --help")
  end
end
