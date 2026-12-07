class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.1.1/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "8d1119a84a933467caee14e673ff3154eb699b163c1d53647770cd4c62062477"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.1.1/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dd6fc8b5f994af2fc52cfba30bac6a3c9c486dcdec80919db96c6be0783a23f6"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.1.1/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c781a3a8c046672bfa05964647434ba10aeb2042bd6d00319312b592c560a970"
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
