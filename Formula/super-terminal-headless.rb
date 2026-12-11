class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.2/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "848755144a13c5a6a56a629aceef876acca73f47abef1ced5f4d422c86719d95"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.2/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "37465a86986afd58bcdfb465cc2e1cdd01a335ccfaa7294f164544202b296a54"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.2/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "277509b98cf319bdff77562214e965a316fc068aef032bc43559f78bdc1886fe"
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
