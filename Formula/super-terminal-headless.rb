class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.0.0/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "5540366dec20ee67c435b1b938884e981b22b304f81a83d90ca9039b3ae87baa"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.0.0/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "78c6cbab96e38e51beeb9e1b69e866d958c6e548a3ad50d9efa5aeadecba4342"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.0.0/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b0de9130f93d7b138a17b77d7c27298b3071a1fd114a263c54a2f9ce038a0319"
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
