class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "2.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.5.1/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "44b9bec822c24045327da8f12364edcca9fc0b803bc7f47945eaa54ea4e6229c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.5.1/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7ac579b51c4b80088420972b7fc0469af1dee1e6311c674411c8d63613490186"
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
