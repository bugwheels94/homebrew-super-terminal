class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.1/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "0c0cad366364f25a882344c5908425501c0df0de3fc9b27ecae7f04b202293db"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.1/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6a0ffd314d85f8b4b9196e3be2226388cbfc1ef33cc413dfa8bfd27d94b1a027"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.1/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fdae640678432016a59f2dead4322f141a120214c1f48893ad633fbc47bcc848"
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
