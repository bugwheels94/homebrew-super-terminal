class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.1.2/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "e3db3bb141abf3b2ed007f024a1e56824c814215e7331c3a9cf08ccd546f20ca"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.1.2/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ed7bb75cb4cf57fa87bbd4888d846effb24111e65fb6376ea0540796418f7631"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.1.2/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5740cad59f5058a34870892fe9ae011f695e53a87b2d24a4f155678da1154da2"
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
