class SuperTerminalHeadless < Formula
  desc "Headless terminal management server with PTY, WebSocket, and SQLite"
  homepage "https://github.com/bugwheels94/super-terminal"
  version "3.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.4.1/super-terminal-headless-aarch64-apple-darwin.tar.gz"
      sha256 "4aa20aeb781c2f8d4a9c3b51b4ec22e61575a2983b31ea310111707d59ade1f6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.4.1/super-terminal-headless-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08412d0b1117619235dae2aa5e772be35ad6381dbc800023d1e5f8261fc888b3"
    end
    if Hardware::CPU.arm?
      url "https://github.com/bugwheels94/super-terminal/releases/download/v3.4.1/super-terminal-headless-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2f42d626a85a8fac27af0dbbc3ed377078978a83935990c1a8cbfddee919f1b4"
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
