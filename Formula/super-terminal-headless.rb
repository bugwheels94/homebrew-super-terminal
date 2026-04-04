class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "2.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.5.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "62b82a7da489c21fd5ecaf02881bb645f000e3e4b1c019c0daaafc015eb837eb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.5.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "153784b7942119d8a5f31e2834a607621b1021dde9002014801d7b93380e9d2c"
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
