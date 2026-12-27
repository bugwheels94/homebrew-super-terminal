cask "super-terminal" do
  version "4.0.1"
  sha256 "fe59307cb15bfcfb8fe6fb69a68e1ed82e34f90c369e2eb2e229cd6d2a36dd14"

  url "https://github.com/bugwheels94/super-terminal/releases/download/v4.0.1/Super.Terminal_4.0.1_aarch64.dmg"
  name "Super Terminal"
  desc "Terminal management desktop app"
  homepage "https://github.com/bugwheels94/super-terminal"

  app "Super Terminal.app"

  caveats <<~CAVEATS
    To add the Claude Code hook and set up Hammerspoon (overlay, project desktops
    and their shortcuts), run:
      curl -fsSL https://raw.githubusercontent.com/bugwheels94/super-terminal/master/install.sh | sh -s -- --no-binary --claude-hooks --hammerspoon
  CAVEATS
end
