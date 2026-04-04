class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "2.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.4.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "4187a6b079100c2c60cd317f66418b799f9b761b075f399bff63b74f778c2796"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.4.0/super-terminal-headless-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4112a4c8b063a1d149994a829c9e3523f650214eeeb3be68642468e4cee1ada5"
    end
  end

  def install
    bin.install "super-terminal-headless"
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
