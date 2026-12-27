class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.4.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "50adab10bf9cf3a65f8387cff521ea9e46fdb7371f28b444a3d89a0bcdf9c204"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.4.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6dc804e474ff161fc7b9a75a923ed03a6f6cbb8574d5999c6772e04039d4e9f5"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.4.0/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bedd646d88b111584cee9628a932af5add19ed29635e23c0e7451dd854754124"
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
