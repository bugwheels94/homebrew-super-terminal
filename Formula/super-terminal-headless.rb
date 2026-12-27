class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.5.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "fe747a94fa47aaf2f9aa9df8c7d82935267852dc55d2c856d16bf8df42b59147"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.5.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b8ff2d9aaf496d5205673f7935f4c0e76e5e28b3b3dae634528016d16cdb4b75"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.5.0/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c82b2cff8b82bb927eb1d1c2e760ced55de68a6e50f443238366ab1370028b41"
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
