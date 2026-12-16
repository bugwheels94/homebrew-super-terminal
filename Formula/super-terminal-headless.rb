class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.3/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "7747fbf77ebbfed0d067ab3c98a177721a493710f9753ce5cc1fbb5133ca8800"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.3/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "033aa8ee91a4fc71358ee7a1bcc53991365efb28e66454281034eccd00810b18"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.2.3/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d80a985c271f68b95dd1a4537f3dcdecc0bc40f001744b84f549d49c51071668"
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
