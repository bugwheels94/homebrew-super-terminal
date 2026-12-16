class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.2.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.4/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "0bfd048f55fde6ffdba5a2ea97ee63946864d2a990cd4abef3b27285336708e4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.4/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a3048787992b011cd25806d69b844cad386aa6a92e7b764ced6a7575fbbfd347"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.4/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "20ebf25036370db934926a1eba78d54ef10d953f68b3a61d921e082e8dff568f"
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
