class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.1.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "e0bae232fd2f776068a53a45a179e10d6ebcc8c6bbeebb54ca5bc2caa0c3a6d6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.1.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2427f4cf9162a8051d95eac78e3c070b1230f72a0345aa8d40a4dfb794fe78d2"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.1.0/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c8135c02a1eff45a24a3e148c76d75e0b671bffc14037a3c3e810940a6151c0a"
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
