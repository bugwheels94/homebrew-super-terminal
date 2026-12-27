class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "4.0.0-beta.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0-beta.3/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "e644a68b915671a1a84c6662ff299b248e0f773c9e3103c87a3dd2941abc9010"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0-beta.3/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3ce918c49fcdb1fc7a6ef157bea1f8a0170d5356a80eaa4a007d406e3ae7d62a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0-beta.3/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e658de702e5971e9a790fb427070888e2635d7265d59348a05304ff0c3fe54ed"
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
