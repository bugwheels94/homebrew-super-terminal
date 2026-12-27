class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.3.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "b6fd557a22c3058648a85cd95fa05a926952c946f6a6630b061d1ce50c72e3ac"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.3.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4e151fe08a4d47f063f05864c620a6313c463f5d47d7437e4bd284b4e8eafd8"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.3.0/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1091155ef8f441ce9e8e5ee25e603cc9cf7e62d8b14c8d1777b7baf26a6d20ad"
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
