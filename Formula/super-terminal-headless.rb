class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.2.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.5/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "a7680c3249a26a4630edc7d8e12a57d1618588ffbae72748bee31e9e8a7355ca"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.5/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fe063dea29848fb1bdb8761e86f01333d815337b5d20132834cd899aca0905d1"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.5/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "55df6dde534635e9ffcce6ecaa3207331e73118541e6db68b7f4b2ff2d9d9ad1"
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
