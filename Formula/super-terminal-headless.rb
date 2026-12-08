class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "532e96f31897d928f98ddd04e9332b646b35dc4bc6109600953ecabdcb7d771b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11605a799dac5cd380bf785666838689d3276d4ca3e072998fdfe5eb5ffe90df"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.0/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4e02892076096a5e0c74b6400c3ffbed084e711ee2f6cd40c4cd421d8d36f924"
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
