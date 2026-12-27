class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "4.0.0-beta.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0-beta.5/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "3a0dec1c1db7d3b562272303302b96666bb850466a3ceae4aefaaad004691f24"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0-beta.5/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "130f4c735e58552785df74509707a84cd6f3036a5abbbe034ee6cadba7912080"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.0-beta.5/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c5b1c5fa9a362896f981cd7021071775d3ca2c7cab5ebdbc270b2e7c4d7219f4"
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
