class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "2.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.3.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "b37d90d2e1d56084b3116138d245c7972a293f165319e7a7d8f63736dae3d31b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v2.3.0/super-terminal-headless-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a407a9bdf139b62d66e8403c40213859bac81d0995596f53a3b5d1cdbaf192b6"
    end
  end

  def install
    bin.install "super-terminal-headless"
  end

  test do
    assert_match "super-terminal", shell_output("#{bin}/super-terminal-headless --help")
  end
end
