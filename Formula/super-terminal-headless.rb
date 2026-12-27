class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "4.0.0-beta.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0-beta.2/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "334761f0538ab461b57cb97c9034a62aa4f2ae64967bd9f4dcd0bdbe00d2c6ae"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0-beta.2/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3657e91dee1359180a87ae0d18d449abe3b2256c1a0c7eed489b717e69b16133"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0-beta.2/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3bd5722cc78fb91807a0f47448f48d0b7395cb1a364a738eac007c4a9c47f52f"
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
