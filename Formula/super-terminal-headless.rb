class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "2.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.5.2/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "4275442012ec77902b45b78a8551209b926c8b2784bb399064922eaa4ea1f88d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.5.2/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "340459160183a0d7646abec9c5c8b8100673013e52fa97771cacd631204a510a"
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
